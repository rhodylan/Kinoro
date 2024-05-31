using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IRefundService
    {
        List<Refund> GetAllRefunds();
        List<Refund> GetAllRefundsByOrgID(string orgId);
        Refund AddRefund(Refund refund);
        void UpdateRefundStatusByRefundId(string refundId, Refund refundIn);
        void DeleteRefundByRefundId(string refundId);
    }
}
