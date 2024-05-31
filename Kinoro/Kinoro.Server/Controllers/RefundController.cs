using Kinoro.Server.Model;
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

        public RefundController(IRefundService refundService, IOrderService orderService)
        {
            this.refundService = refundService;
            this.orderService = orderService;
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

            return refundService.AddRefund(refund);
        }

        [HttpPut("{refundId}")]
        public ActionResult UpdateRefundStatusByRefundId(string refundId, [FromBody] Refund refundIn)
        {
            //if refund status is completed, update order status to refunded
            if (refundIn.RefundStatus == "completed")
            {
                refundIn.Order.OrderStatus = "refunded";

                orderService.UpdateOrderByOrderId(refundIn.Order.OrderId, refundIn.Order);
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
