using Kinoro.Server.Model;
using Kinoro.Server.Model.OrderModel;

namespace Kinoro.Server.Service
{
    public interface IBillingService
    {
        List<Billing> GetAllBillings();
        Billing GetBillingByBillId(string billId);
        Billing GetBillingByOrderId(string orderId);
        Billing AddBilling(Billing billing);
        void UpdateBillingOrderStatus(string orderId, Order orderIn);
        void UpdateBillingAssignOrder(string orderId, string teamId, OrderTracking orderTracking);
        void UpdateBillingCompleteOrder(string orderId, Order orderIn);
        void DeleteBillingByBillingId(string billingId);
        void DeleteBillingByOrderId(string orderId);
    }
}
