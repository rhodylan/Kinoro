using Kinoro.Server.Model.OrderModel;

namespace Kinoro.Server.Service
{
    public interface IOrderService
    {
        List<Order> GetAllOrders();
        List<Order> GetAllOrdersByOrgID(string orgId);
        List<Order> GetAllOrdersByTeamID(string teamId);
        Order GetOrderByOrderId(string orderId);
        Order AddOrder(Order order);
        void UpdateOrderByOrderId(string orderId, Order orderIn);
        void AssignTeamToOrder(string orderId, string teamId, OrderTracking orderTracking);
        void CompleteOrder(Order orderIn);
        void DeleteOrderByOrgId(string orgId);
        void DeleteOrderByOrderId(string orderId);
        string EmailOrderCreated(string custName, string id, double totalPrice, int totalTree, Order order);
    }
}
