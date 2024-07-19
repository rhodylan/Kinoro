using Kinoro.Server.Model;
using Kinoro.Server.Model.OrderModel;
using Kinoro.Server.Service;
using Kinoro.Server.Service.AzureBlob;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class OrderController : ControllerBase
    {
        private readonly IOrderService orderService;
        private readonly ICustomerService customerService;
        private readonly ICoordinateService coordinateService;
        private readonly IBillingService billingService;
        private readonly IBlobService blobService;
        private readonly IEmailService emailService;
        private readonly ICertificateService certificateService;
        
        public OrderController(IOrderService orderService, ICustomerService customerService, ICoordinateService coordinateService, IBillingService billingService, IBlobService blobService, IEmailService emailService, ICertificateService certificateService)
        {
            this.orderService = orderService;
            this.customerService = customerService;
            this.coordinateService = coordinateService;
            this.billingService = billingService;
            this.blobService = blobService;
            this.emailService = emailService;
            this.certificateService = certificateService;
        }

        [HttpGet]
        public ActionResult<List<Order>> GetOrdersByOrgId([FromQuery] string orgId)
        {
            return orderService.GetAllOrdersByOrgID(orgId);
        }

        [HttpGet("plantingTeam")]
        public ActionResult<List<Order>> GetOrdersByTeamId([FromQuery] string teamId) 
        {
            return orderService.GetAllOrdersByTeamID(teamId);
        }

        [HttpGet("{orderId}")]
        public ActionResult<Order> GetOrderByOrderId(string orderId)
        {
            var order = orderService.GetOrderByOrderId(orderId);

            if (order == null)
            {
                return NotFound($"Order with Id = {orderId} not found");
            }

            return order;
        }

        [HttpGet("image")]
        public async Task<IActionResult> GetImage([FromQuery] string orderImage)
        {
            try
            {
                // Extract the file name from the URL
                Uri uri = new Uri(orderImage);
                string fileName = Path.GetFileName(uri.LocalPath);

                var imageData = await blobService.DownloadFileAsync(fileName);
                string contentType;

                // Determine the content type based on the file extension
                string extension = Path.GetExtension(fileName).ToLowerInvariant();
                switch (extension)
                {
                    case ".jpg":
                    case ".jpeg":
                        contentType = "image/jpeg";
                        break;
                    case ".png":
                        contentType = "image/png";
                        break;
                    case ".gif":
                        contentType = "image/gif";
                        break;
                    default:
                        contentType = "application/octet-stream";
                        break;
                }

                return File(imageData, contentType);
            }
            catch (Exception ex)
            {
                return StatusCode(500, ex.Message);
            }
        }
        
        [HttpGet("verifyOrder")]
        public ActionResult VerifyOrder(string orderId)
        {
            var existingOrder = orderService.GetOrderByOrderId(orderId);

            if (existingOrder.Customer.CustEmail != null)
            {
                //generate random 6-digit code
                Random random = new Random();
                int code = random.Next(100000, 999999);

                //email the code to the customer
                string subject = "OTP code for order " + orderId;
                string body = "<p style='margin-bottom: 15px;'>Dear " + existingOrder.Customer.CustName + ",</p>";
                body += "<p style='margin-bottom: 15px;'>Your OTP code for order " + orderId + " is " + code + ". Please don't share this code with anyone. Beware of scammer!</p>";
                body += "<p style='margin-bottom: 15px;'>Kinoro</p>";
                body += "<p style='margin-bottom: 15px;'>This is automated message. Please do not reply here.</p>";

                emailService.EmailUser(existingOrder.Customer.CustEmail, subject, body);

                return Ok(new { message = "OTP code sent to the customer." , code, existingOrder.Customer.CustEmail});
            }

            return BadRequest(new { message = "Customer email is not available." });
        }

        [HttpPost]
        public ActionResult<Order> Post([FromBody] Order order)
        {
            Random random = new Random();

            //logic to generate sequential customer ID
            var lastCust = customerService.GetAllCustomers().LastOrDefault();
            string numericPartCust = new string(lastCust?.CustId.Where(char.IsDigit).ToArray());
            var lastCustId = lastCust == null ? 0 : int.Parse(numericPartCust);
            string newCustId = "CU" + (lastCustId + 1).ToString("000");

            order.Customer.CustId = newCustId;

            customerService.AddCustomer(order.Customer);

            //logic to generate sequential order ID
            var lastOrder = orderService.GetAllOrders().LastOrDefault();
            string numericPart = new string(lastOrder?.OrderId.Where(char.IsDigit).ToArray());
            var lastId = lastOrder == null ? 0 : int.Parse(numericPart.Substring(0, 3));
            string newId = "OD" + (lastId + 1).ToString("000") + "-" + random.Next(100000, 999999).ToString("000000");

            order.OrderId = newId;

            // order date
            order.OrderDateCreated = DateTime.Now.ToString("dd-MM-yyyy");

            // add the tracking details
            var orderTracking = new OrderTracking
            {
                TrackDescription = "Order " + newId + " created",
                TrackDate = order.OrderDateCreated,
            };

            order.OrderTracking.Add(orderTracking);

            string subject = newId + " Order Created";

            string body = orderService.EmailOrderCreated(order.Customer.CustName, newId, order.TotalPrice, order.TotalTree, order);

            emailService.EmailUser(order.Customer.CustEmail, subject, body);
            orderService.AddOrder(order);

            return order;
        }

        [HttpPut("{orderId}")]
        public ActionResult Put(string orderId, [FromBody] Order order)
        {
            var existingOrder = orderService.GetOrderByOrderId(orderId);

            if (existingOrder == null)
            {
                return NotFound($"Order with Id = {orderId} not found");
            }

            orderService.UpdateOrderByOrderId(orderId, order);

            return Ok(new {message = "Order updated successfully.", order });
        }

        [HttpPatch("assignOrder")]
        public ActionResult Patch([FromQuery] string orderId, [FromQuery] string teamId)
        {
            var existingOrder = orderService.GetOrderByOrderId(orderId);
            var orderTracking = new OrderTracking();

            if (existingOrder == null)
            {
                return NotFound($"Order with Id = {orderId} not found");
            }

            var order = new Order
            {
                OrderId = orderId,
                TeamId = teamId
            };

            //checked if the order tracking is already assigned to the same team
            if(existingOrder.TeamId == teamId)
            {
                return BadRequest(new { message = "No update since the planting team is equal." });
            }

            if (existingOrder.OrderTracking.Any(x => x.TrackDescription.Contains("assigned to team")))
            {
                orderTracking = new OrderTracking
                {
                    TrackDescription = "Order " + orderId + " changed the planting team and assigned to team " + teamId,
                    TrackDate = DateTime.Now.ToString("dd-MM-yyyy"),
                };
               
            } else
            {
                // add order tracking details
                orderTracking = new OrderTracking
                {
                    TrackDescription = "Order " + orderId + " assigned to team " + teamId,
                    TrackDate = DateTime.Now.ToString("dd-MM-yyyy"),
                };
            }

            orderService.AssignTeamToOrder(orderId, teamId, orderTracking);

            // update on the billing service
            billingService.UpdateBillingAssignOrder(orderId, teamId, orderTracking);

            return Ok(new {message = "Order assigned successfully.", order });
        }

        [HttpPatch("completeOrder")]
        public async Task<IActionResult> CompleteOrder(IFormFile imageFile, IFormFile certFile, [FromForm] string orderId, [FromForm] string customerEmail, [FromForm] string customerName, [FromForm] double latitude, [FromForm] double longitude)
        {
            var existingOrder = orderService.GetOrderByOrderId(orderId);

            if (existingOrder == null)
            {
                return NotFound($"Order with Id = {orderId} not found");
            }

            // Upload the image to Azure Blob Storage
            var fileExtension = Path.GetExtension(imageFile.FileName);
            var imageUrl = await blobService.UploadFileAsync(imageFile.OpenReadStream(), $"{orderId}-image{fileExtension}");

            // Upload the cert to Azure Blob Storage
            var certUrl = await blobService.UploadFileAsync(certFile.OpenReadStream(), $"{orderId}-cert.pdf");

            // Logic to generate sequential coordinate ID
            var lastCoord = coordinateService.GetAllCoordinates().LastOrDefault();
            string numericPartCoord = new string(lastCoord?.CoordId.Where(char.IsDigit).ToArray());
            var lastCoordId = lastCoord == null ? 0 : int.Parse(numericPartCoord);
            string newCoordId = "CO" + (lastCoordId + 1).ToString("000");  

            var orderCoords = new Coordinate
            {
                CoordId = newCoordId,
                Latitude = latitude,
                Longitude = longitude
            };

            // logic to generate sequential certificate ID
            var lastCert = certificateService.GetAllCertificates().LastOrDefault();
            string numericPartCert = new string(lastCert?.CertId.Where(char.IsDigit).ToArray());
            var lastCertId = lastCert == null ? 0 : int.Parse(numericPartCert);
            string newCertId = "CE" + (lastCertId + 1).ToString("000");

            var orderCert = new Certificates
            {
                CertId = newCertId,
                OrderId = orderId,
                CustName = customerName,
                CertImage = certUrl,
            };

            existingOrder.OrderImage = imageUrl;
            existingOrder.OrderCoords = orderCoords;
            existingOrder.OrderStatus = "completed";

            // add order tracking details
            var orderTracking = new OrderTracking
            {
                TrackDescription = "Order " + orderId + " completed",
                TrackDate = DateTime.Now.ToString("dd-MM-yyyy"),
            };

            existingOrder.OrderTracking.Add(orderTracking);

            //inform customer that the order is completed
            string subject = orderId + " Order Completed";
            string body = "Dear " + customerName + ",\n\nYour order with ID " + orderId + " has been completed. Please check the image and certificate attached. You can also track your order on the official website.\n\nThank you for choosing us!\n\n\nKinoro\n\nThis is automated message. Please do not reply here.";

            emailService.EmailUserWithAttachment(customerEmail, orderId, subject, body, imageFile, certFile);
            certificateService.GenerateCertificate(orderCert);
            orderService.CompleteOrder(existingOrder);
            orderService.UpdateOrderByOrderId(orderId, existingOrder);
            coordinateService.AddCoordinate(orderCoords);

            // update on the billing service
            billingService.UpdateBillingCompleteOrder(orderId, existingOrder);
            billingService.UpdateBillingOrderStatus(orderId, existingOrder);

            return Ok(new { message = "Order completed successfully!" });
        }

        [HttpDelete("{orderId}")]
        public ActionResult Delete(string orderId)
        {
            var existingOrder = orderService.GetOrderByOrderId(orderId);

            if (existingOrder == null)
            {
                return NotFound($"Order with Id = {orderId} not found");
            }

            orderService.DeleteOrderByOrderId(orderId);

            return Ok(new {message = "Order deleted successfully."});
        }
    }
}
