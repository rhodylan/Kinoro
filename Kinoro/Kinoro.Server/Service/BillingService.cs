using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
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

        public List<Billing> GetAllBillingsByOrderId(string orderId)
        {
            var filter = Builders<Billing>.Filter.Eq(billing => billing.Order.OrderId, orderId);
            var listBillings = _billing.Find(filter).ToList();

            return listBillings;
        }

        public Billing GetBillingByBillId(string billId)
        {
            var getBilling = _billing.Find<Billing>(billing => billing.BillId == billId).FirstOrDefault();

            return getBilling;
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
