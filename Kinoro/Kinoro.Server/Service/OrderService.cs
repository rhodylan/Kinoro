using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class OrderService : IOrderService
    {
        private readonly IMongoCollection<Order> _order;

        public OrderService(IOrderCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _order = database.GetCollection<Order>(settings.OrderCollectionName);
        }

        public Order AddOrder(Order order)
        {
            _order.InsertOne(order);

            return order;
        }
        
        public List<Order> GetAllOrders()
        {
            var listOrders = _order.Find(order => true).ToList();

            return listOrders;
        }

        public List<Order> GetAllOrdersByOrgID(string orgId)
        {
            var filter = Builders<Order>.Filter.ElemMatch(order => order.PackageDetails, pd => pd.Package.OrgId == orgId);
            var listOrders = _order.Find(filter).ToList();

            return listOrders;
        }    

        public List<Order> GetAllOrdersByTeamID(string teamId)
        {
            var listOrders = _order.Find(order => order.TeamId == teamId).ToList();

            return listOrders;
        }    
        
        public Order GetOrderByOrderId(string orderId)
        {
            var getOrder = _order.Find<Order>(order => order.OrderId == orderId).FirstOrDefault();

            return getOrder;
        }

        public void DeleteOrderByOrgId(string orgId)
        {
            // KIV this one if use later will check on it
            var filter = Builders<Order>.Filter.ElemMatch(order => order.PackageDetails, pd => pd.Package.OrgId == orgId);
            _order.DeleteMany(filter);
        }

        public void DeleteOrderByOrderId(string orderId)
        {
            _order.DeleteOne(order => order.OrderId == orderId);
        }
        
        // this method only update the OrderStatus
        public void UpdateOrderByOrderId(string orderId, Order orderIn)
        {
            var existingOrder = _order.Find<Order>(order => order.OrderId == orderId).FirstOrDefault();

            // check if the orderStatus is different
            if (existingOrder.OrderStatus != orderIn.OrderStatus)
            {
                var filter = Builders<Order>.Filter.Eq("_id", orderId);
                var update = Builders<Order>.Update.Set("orderStatus", orderIn.OrderStatus);

                _order.UpdateOne(filter, update);
            }
        }

        // this method assign the teamID to the order
        public void AssignTeamToOrder(string orderId, string teamId)
        {
            var filter = Builders<Order>.Filter.Eq("_id", orderId);
            var update = Builders<Order>.Update.Set("teamID", teamId);

            _order.UpdateOne(filter, update);
        }

        // this method complete order with image and coordinate
        public void CompleteOrder(Order orderIn) 
        {
            var existingOrder = _order.Find<Order>(order => order.OrderId == orderIn.OrderId).FirstOrDefault();

            // check if the orderImg is different
            if (existingOrder.OrderImage != orderIn.OrderImage)
            {
                var filter = Builders<Order>.Filter.Eq("_id", orderIn.OrderId);
                var update = Builders<Order>.Update.Set("orderImg", orderIn.OrderImage);
                _order.UpdateOne(filter, update);
            }

            // check if the orderCoords is different
            if (existingOrder.OrderCoords != orderIn.OrderCoords)
            {
                var filter = Builders<Order>.Filter.Eq("_id", orderIn.OrderId);
                var update = Builders<Order>.Update.Set("orderCoords", orderIn.OrderCoords);
                _order.UpdateOne(filter, update);
            }
        }
    }
}
