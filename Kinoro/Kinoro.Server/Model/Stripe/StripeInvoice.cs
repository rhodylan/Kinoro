namespace Kinoro.Server.Model.Stripe
{
    public class StripeInvoice
    {
        public string CustName { get; set; } = string.Empty;
        public string CustEmail { get; set; } = string.Empty;
        public int Amount { get; set; }
        public string Description { get; set; } = string.Empty;
    }
}
