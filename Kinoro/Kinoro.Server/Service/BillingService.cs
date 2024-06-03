using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using Kinoro.Server.Model.OrderModel;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class BillingService : IBillingService
    {
        private readonly IMongoCollection<Billing> _billing;

        public BillingService(IBillingCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _billing = database.GetCollection<Billing>(settings.BillingCollectionName);
        }

        public Billing AddBilling(Billing billing)
        {
            _billing.InsertOne(billing);

            return billing;
        }

        public List<Billing> GetAllBillings()
        {
            var listBillings = _billing.Find(billing => true).ToList();

            return listBillings;
        }

        public Billing GetBillingByOrderId(string orderId)
        {
            var getBilling = _billing.Find<Billing>(billing => billing.Order.OrderId == orderId).FirstOrDefault();

            return getBilling;
        }

        public Billing GetBillingByBillId(string billId)
        {
            var getBilling = _billing.Find<Billing>(billing => billing.BillId == billId).FirstOrDefault();

            return getBilling;
        }

        public void UpdateBillingOrderStatus(string orderId, Order orderIn)
        {
            var filter = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);
            var update = Builders<Billing>.Update.Set(billing => billing.BillStatus, orderIn.OrderStatus);

            _billing.UpdateOne(filter, update);
        }

        public void UpdateBillingAssignOrder(string orderId, string teamId, OrderTracking orderTracking)
        {
            var filter = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);

            // Update the teamID
            var update = Builders<Billing>.Update.Set(billing => billing.Order.TeamId, teamId);

            _billing.UpdateOne(filter, update);

            // Add the order tracking
            update = Builders<Billing>.Update.Push(billing => billing.Order.OrderTracking, orderTracking);

            _billing.UpdateOne(filter, update);
        }

        public void UpdateBillingCompleteOrder(string orderId, Order orderIn)
        {
            var existingBilling = _billing.Find<Billing>(billing => billing.Order.OrderId == orderId).FirstOrDefault();

            // check if the orderImg is different
            if (existingBilling.Order.OrderImage != orderIn.OrderImage)
            {
                var filter = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);
                var update = Builders<Billing>.Update.Set(billing => billing.Order.OrderImage, orderIn.OrderImage);

                _billing.UpdateOne(filter, update);
            }

            // check if the orderCoords is different
            if (existingBilling.Order.OrderCoords != orderIn.OrderCoords)
            {
                var filter = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);
                var update = Builders<Billing>.Update.Set(billing => billing.Order.OrderCoords, orderIn.OrderCoords);

                _billing.UpdateOne(filter, update);
            }

            // Add order tracking
            var filter2 = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);
            var update2 = Builders<Billing>.Update.Push(billing => billing.Order.OrderTracking, orderIn.OrderTracking[0]);

            _billing.UpdateOne(filter2, update2);
        }

        public void DeleteBillingByBillingId(string billingId)
        {
            _billing.DeleteOne(billing => billing.BillId == billingId);
        }

        public void DeleteBillingByOrderId(string orderId)
        {
            var filter = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);
            _billing.DeleteMany(filter);
        }
    }
}
