using Kinoro.Server.Model;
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
        private readonly IBillingService billingService;
        private readonly ICoordinateService coordinateService;
        private readonly IBlobService blobService;
        private readonly IEmailService emailService;
        private readonly ICertificateService certificateService;
        
        public OrderController(IOrderService orderService, ICustomerService customerService, IBillingService billingService, ICoordinateService coordinateService, IBlobService blobService, IEmailService emailService, ICertificateService certificateService)
        {
            this.orderService = orderService;
            this.customerService = customerService;
            this.billingService = billingService;
            this.coordinateService = coordinateService;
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

        [HttpGet("{id}")]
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

        [HttpPost]
        public ActionResult<Order> Post([FromBody] Order order)
        {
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
            var lastId = lastOrder == null ? 0 : int.Parse(numericPart);
            string newId = "OD" + (lastId + 1).ToString("000");

            order.OrderId = newId;

            // order date
            order.OrderDateCreated = DateTime.Now.ToString("dd-MM-yyyy");

            string subject = newId + " Order Created";

            string body = "<p style='margin-bottom: 15px;'>Dear " + order.Customer.CustName + ",</p>";
            body += "<p style='margin-bottom: 15px;'>Your order with ID " + newId + " has been created. Please find below the details of your order:</p>";

            // Table headers
            body += "<table border='1' style='border-collapse: collapse; width: 100%; margin-bottom: 15px;'>";
            body += "<tr><th style='padding: 8px;'>Package Name</th><th style='padding: 8px;'>Quantity</th><th style='padding: 8px;'>Total Price</th></tr>";

            // Iterate through each package detail in the order
            foreach (var packageDetail in order.PackageDetails)
            {
                body += "<tr>";
                body += "<td style='padding: 8px;'>" + packageDetail.Package.PackName + "</td>";
                body += "<td style='padding: 8px;'>" + packageDetail.Quantity + "</td>";
                body += "<td style='padding: 8px;'>RM " + (packageDetail.Package.PackPrice * packageDetail.Quantity) + "</td>";
                body += "</tr>";
            }

            body += "</table>";

            // Add total price and total number of trees
            body += "<p style='margin-bottom: 15px;'>Total Price: RM " + order.TotalPrice + "</p>";
            body += "<p style='margin-bottom: 15px;'>Total Number of Trees: " + order.TotalTree + "</p>";
            body += "<p style='margin-bottom: 15px;'>For tracking, your order ID is: " + newId + "</p>";
            body += "<p style='margin-bottom: 15px;'>Thank you for choosing us!</p>";
            body += "<p style='margin-bottom: 15px;'>Kinoro</p>";
            body += "<p style='margin-bottom: 15px;'>This is an automated message. Please do not reply here.</p>";


            emailService.EmailUser(order.Customer.CustEmail, subject, body);
            orderService.AddOrder(order);

            return Ok(new {message = "Order created successfully.", order });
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

            if (existingOrder == null)
            {
                return NotFound($"Order with Id = {orderId} not found");
            }

            var order = new Order
            {
                OrderId = orderId,
                TeamId = teamId
            };

            orderService.AssignTeamToOrder(orderId, teamId);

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

            //inform customer that the order is completed
            string subject = orderId + " Order Completed";
            string body = "Dear " + customerName + ",\n\nYour order with ID " + orderId + " has been completed. Please check the image and certificate attached. You can also track your order on the official website.\n\nThank you for choosing us!\n\n\nKinoro\n\nThis is automated message. Please do not reply here.";

            emailService.EmailUserWithAttachment(customerEmail, orderId, subject, body, imageFile, certFile);
            certificateService.GenerateCertificate(orderCert);
            orderService.CompleteOrder(existingOrder);
            orderService.UpdateOrderByOrderId(orderId, existingOrder);
            coordinateService.AddCoordinate(orderCoords);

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
