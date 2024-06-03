using Kinoro.Server.Model.OrderModel;
using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Billing
    {
        [BsonId]
        [BsonElement("billId")]
        public string BillId { get; set; } = string.Empty;

        [BsonElement("billStatus")]
        public string BillStatus { get; set; } = string.Empty;

        [BsonElement("paymentIntentId")]
        public string PaymentIntentId { get; set; } = string.Empty;

        [BsonElement("order")]
        public Order Order { get; set; } = new Order();
    }
}
