using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IBillingService
    {
        List<Billing> GetAllBillings();
        Billing GetBillingByBillId(string billId);
        List<Billing> GetAllBillingsByOrderId(string orderId);
        Billing AddBilling(Billing billing);
        void DeleteBillingByBillingId(string billingId);
        void DeleteBillingByOrderId(string orderId);
    }
}
