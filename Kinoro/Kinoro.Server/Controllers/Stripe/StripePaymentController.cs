using Kinoro.Server.Model.Stripe;
using Kinoro.Server.Model;
using Microsoft.AspNetCore.Mvc;
using Stripe;

namespace Kinoro.Server.Controllers.Stripe
{
    [ApiController]
    [Route("api/[controller]")]
    public class StripePaymentController : ControllerBase
    {
        [HttpPost("create-payment-intent")]
        public async Task<IActionResult> CreatePaymentIntent([FromBody] StripePaymentIntendRequest request)
        {
            var options = new PaymentIntentCreateOptions
            {
                Amount = request.Amount,
                Currency = "myr",
                AutomaticPaymentMethods = new PaymentIntentAutomaticPaymentMethodsOptions
                {
                    Enabled = true,
                },
            };

            var service = new PaymentIntentService();
            var paymentIntent = await service.CreateAsync(options);

            //return the paymentIntentId and clientSecret
            return Ok(new { paymentIntentId = paymentIntent.Id, clientSecret = paymentIntent.ClientSecret });
        }

        // Send invoice
        [HttpPost("send-invoice")]
        public async Task<IActionResult> SendInvoice([FromBody] StripeInvoice stripeInvoice)
        {
            var customerOptions = new CustomerCreateOptions
            {
                Name = stripeInvoice.CustName,
                Email = stripeInvoice.CustEmail,
            };

            var customerService = new CustomerService();
            var customer = await customerService.CreateAsync(customerOptions);

            var invoiceItemOptions = new InvoiceItemCreateOptions
            {
                Customer = customer.Id,
                Amount = stripeInvoice.Amount,
                Currency = "myr",
                Description = stripeInvoice.Description,
            };

            var invoiceItemService = new InvoiceItemService();
            await invoiceItemService.CreateAsync(invoiceItemOptions);

            var invoiceOptions = new InvoiceCreateOptions
            {
                Customer = customer.Id,
                CollectionMethod = "send_invoice",
                DaysUntilDue = 30,
            };

            var invoiceService = new InvoiceService();
            var invoice = await invoiceService.CreateAsync(invoiceOptions);

            var finalInvoice = await invoiceService.FinalizeInvoiceAsync(invoice.Id);

            return Ok(new { invoiceUrl = finalInvoice.HostedInvoiceUrl });
        }

        [HttpPost("refund-payment")]
        public async Task<IActionResult> RefundPayment([FromBody] StripeRefundRequest request)
        {
            var refundOptions = new RefundCreateOptions
            {
                PaymentIntent = request.PaymentIntentId,
                Amount = request.Amount,
            };

            var refundService = new RefundService();
            var refund = await refundService.CreateAsync(refundOptions);

            return Ok(new { refundId = refund.Id, status = refund.Status });
        }
    }
}
