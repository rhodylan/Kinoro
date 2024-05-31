using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class RefundService : IRefundService
    {
        private readonly IMongoCollection<Refund> _refunds;

        public RefundService(IRefundCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _refunds = database.GetCollection<Refund>(settings.RefundCollectionName);
        }

        public List<Refund> GetAllRefunds()
        {
            return _refunds.Find(refund => true).ToList();
        }

        public List<Refund> GetAllRefundsByOrgID(string orgId)
        {
            var filter = Builders<Refund>.Filter.ElemMatch(
                refund => refund.Order.PackageDetails,
                packageDetail => packageDetail.Package.OrgId == orgId);

            return _refunds.Find(filter).ToList();
        }

        public Refund AddRefund(Refund refund)
        {
            _refunds.InsertOne(refund);
            return refund;
        }

        // this method is to update the refundstatus
        public void UpdateRefundStatusByRefundId(string refundId, Refund refundIn)
        {
            var existingRefund = _refunds.Find<Refund>(refund => refund.RefundId == refundId).FirstOrDefault();

            // check if the refund status is different
            if (existingRefund.RefundStatus != refundIn.RefundStatus)
            {
                var filter = Builders<Refund>.Filter.Eq(refund => refund.RefundId, refundId);
                var update = Builders<Refund>.Update.Set(refund => refund.RefundStatus, refundIn.RefundStatus);

                _refunds.UpdateOne(filter, update);
            }
        }

        public void DeleteRefundByRefundId(string refundId)
        {
            _refunds.DeleteOne(refund => refund.RefundId == refundId);
        }
    }
}
