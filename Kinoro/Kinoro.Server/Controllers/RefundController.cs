using Kinoro.Server.Model;
using Kinoro.Server.Model.OrderModel;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class RefundController : ControllerBase
    {
        private readonly IRefundService refundService;
        private readonly IOrderService orderService;
        private readonly IBillingService billingService;
        private readonly IEmailService emailService;

        public RefundController(IRefundService refundService, IOrderService orderService, IBillingService billingService, IEmailService emailService)
        {
            this.refundService = refundService;
            this.orderService = orderService;
            this.billingService = billingService;
            this.emailService = emailService;
        }

        [HttpGet]
        public ActionResult<List<Refund>> GetAllRefundsByOrgID(string orgId)
        {
            return refundService.GetAllRefundsByOrgID(orgId);
        }

        [HttpPost]
        public ActionResult<Refund> AddRefund([FromBody] Refund refund)
        {
            //logic to generate sequential refund ID
            var lastRefund = refundService.GetAllRefunds().LastOrDefault();
            string numericPartRef = new string(lastRefund?.RefundId.Where(char.IsDigit).ToArray());
            var lastRefundId = lastRefund == null ? 0 : int.Parse(numericPartRef);
            string newRefundId = "REF" + (lastRefundId + 1).ToString("000");

            refund.RefundId = newRefundId;
            refund.RefundStatus = "pending";
            
            string custEmail = refund.Order.Customer.CustEmail;
            string custName = refund.Order.Customer.CustName;

            //email the customer about the refund
            string subject = newRefundId + " Refund Request Submitted";
            string body = "<p style='margin-bottom: 15px;'>Dear " + custName + ",</p>";
            body += "<p style='margin-bottom: 15px;'> Your refund request has been submitted. We will process it as soon as possible.</p>";
            body += "<p style='margin-bottom: 15px;'>Kinoro</p>";
            body += "<p style='margin-bottom: 15px;'>This is automated message. Please do not reply here.</p>";

            //send email to customer
            emailService.EmailUser(custEmail, subject, body);

            return refundService.AddRefund(refund);
        }

        [HttpPut("{refundId}")]
        public ActionResult UpdateRefundStatusByRefundId(string refundId, [FromBody] Refund refundIn)
        {
            string subject = refundId + " Refund Request Approved";
            string body = "<p style='margin-bottom: 15px;'>Dear " + refundIn.Order.Customer.CustName + ",</p>";
            body += "<p style='margin-bottom: 15px;'>Your refund request has been approved. Please note that the refund may take 2 - 3 business days to be reflected on your account.</p>";
            body += "<p style='margin-bottom: 15px;'>Kinoro</p>";
            body += "<p style='margin-bottom: 15px;'>This is automated message. Please do not reply here.</p>";

            //if refund status is completed, update order status to refunded
            if (refundIn.RefundStatus == "completed")
            {
                refundIn.Order.OrderStatus = "refunded";

                emailService.EmailUser(refundIn.Order.Customer.CustEmail, subject, body);

                // update the order status
                var orderTracking = new OrderTracking
                {
                    TrackDescription = "Order " + refundIn.Order.OrderId + " has been refunded",
                    TrackDate = DateTime.Now.ToString("dd-MM-yyyy"),
                };

                refundIn.Order.OrderTracking.Add(orderTracking);

                orderService.UpdateOrderByOrderId(refundIn.Order.OrderId, refundIn.Order);

                // update order status on the billing
                billingService.UpdateBillingOrderStatus(refundIn.Order.OrderId, refundIn.Order);
            }

            refundService.UpdateRefundStatusByRefundId(refundId, refundIn);

            return Ok(new { message = "Refund updated", refundIn });
        }

        [HttpDelete("{refundId}")]
        public ActionResult DeleteRefundByRefundId(string refundId)
        {
            refundService.DeleteRefundByRefundId(refundId);
            return Ok();
        }
    }
}
