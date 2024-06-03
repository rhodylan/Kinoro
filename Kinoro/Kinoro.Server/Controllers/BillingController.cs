using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class BillingController : ControllerBase
    {
        private readonly IBillingService billingService;

        public BillingController(IBillingService billingService)
        {
            this.billingService = billingService;
        }

        [HttpGet("{orderId}")]
        public ActionResult<Billing> GetAllBillingsByOrderId(string orderId)
        {
            return billingService.GetBillingByOrderId(orderId);
        }

        [HttpPost]
        public ActionResult<Billing> Post([FromBody] Billing billing)
        {
            //logic to generate sequential bill ID
            var lastBill = billingService.GetAllBillings().LastOrDefault();
            string numericPartBill = new string(lastBill?.BillId.Where(char.IsDigit).ToArray());
            var lastBillId = lastBill == null ? 0 : int.Parse(numericPartBill);
            string newBillId = "BILL" + (lastBillId + 1).ToString("000");

            billing.BillId = newBillId;

            billingService.AddBilling(billing);

            return Ok(new { message = "Bill created successfully.", billing });
        }
    }
}
