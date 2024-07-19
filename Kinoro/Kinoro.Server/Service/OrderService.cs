using Kinoro.Server.Model.DatabaseSettings;
using Kinoro.Server.Model.OrderModel;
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

            // add order tracking if available in the orderIn -- NEW ADDITION
            if (orderIn.OrderTracking.Count > 0)
            {
                existingOrder.OrderTracking.Add(orderIn.OrderTracking[orderIn.OrderTracking.Count - 1]);

                var filter2 = Builders<Order>.Filter.Eq("_id", orderId);
                var update2 = Builders<Order>.Update.Set("orderTracking", existingOrder.OrderTracking);

                _order.UpdateOne(filter2, update2);
            }
        }

        // this method assign the teamID to the order
        public void AssignTeamToOrder(string orderId, string teamId, OrderTracking orderTracking)
        {
            var filter = Builders<Order>.Filter.Eq("_id", orderId);
            var update = Builders<Order>.Update.Set("teamID", teamId);

            _order.UpdateOne(filter, update);

            // Add order tracking
            var existingOrder = _order.Find<Order>(order => order.OrderId == orderId).FirstOrDefault();
            existingOrder.OrderTracking.Add(orderTracking);

            var filter2 = Builders<Order>.Filter.Eq("_id", orderId);
            var update2 = Builders<Order>.Update.Set("orderTracking", existingOrder.OrderTracking);

            _order.UpdateOne(filter2, update2);
        }

        // method complete order with image and coordinate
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

            // add order tracking - pick the last array of the orderId
            if(orderIn.OrderTracking.Count > existingOrder.OrderTracking.Count)
            {
                var filter2 = Builders<Order>.Filter.Eq("_id", orderIn.OrderId);
                var update2 = Builders<Order>.Update.Set("orderTracking", existingOrder.OrderTracking);

                _order.UpdateOne(filter2, update2);

            } else
            {
                existingOrder.OrderTracking.Add(orderIn.OrderTracking[orderIn.OrderTracking.Count - 1]);

                var filter2 = Builders<Order>.Filter.Eq("_id", orderIn.OrderId);
                var update2 = Builders<Order>.Update.Set("orderTracking", existingOrder.OrderTracking);

                _order.UpdateOne(filter2, update2);
            }
        }

        // method to email order created
        public string EmailOrderCreated(string custName, string id, double totalPrice, int totalTree, Order order)
        {
            string body = "<p style='margin-bottom: 15px;'>Dear " + custName + ",</p>";
            body += "<p style='margin-bottom: 15px;'>Your order with ID " + id + " has been created. Please find below the details of your order:</p>";

            // Table headers
            body += "<table border='1' style='border-collapse: collapse; width: 100%; margin-bottom: 15px;'>";
            body += "<tr><th style='padding: 8px;'>Package Name</th><th style='padding: 8px;'>Quantity</th><th style='padding: 8px;'>Total Price</th></tr>";

            // Iterate through each package detail in the order
            foreach (var packageDetail in order.PackageDetails)
            {
                body += "<tr>";
                body += "<td style='padding: 8px;'>" + packageDetail.Package.PackName + "</td>";
                body += "<td style='padding: 8px;'>" + packageDetail.Quantity + "</td>";
                body += "<td style='padding: 8px;'>RM " + (packageDetail.Package.PackPrice * packageDetail.Quantity) + "</td>";
                body += "</tr>";
            }

            body += "</table>";

            // Add total price and total number of trees
            body += "<p style='margin-bottom: 15px;'>Total Price: RM " + totalPrice + "</p>";
            body += "<p style='margin-bottom: 15px;'>Total Number of Trees: " + totalTree + "</p>";
            body += "<p style='margin-bottom: 15px;'>For tracking, your order ID is: " + id + "</p>";
            body += "<p style='margin-bottom: 15px;'>Thank you for choosing us!</p>";
            body += "<p style='margin-bottom: 15px;'>Kinoro</p>";
            body += "<p style='margin-bottom: 15px;'>This is an automated message. Please do not reply here.</p>";

            return body;

        }
    }
}
