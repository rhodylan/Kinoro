namespace Kinoro.Server.Model.Stripe
{
    public class StripeRefundRequest
    {
        public string PaymentIntentId { get; set; } = string.Empty;
        public long Amount { get; set; }
    }
}
