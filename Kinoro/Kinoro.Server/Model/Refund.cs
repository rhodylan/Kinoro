using Kinoro.Server.Model.OrderModel;
using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Refund
    {
        [BsonId]
        [BsonElement("refundId")]
        public string RefundId { get; set; } = string.Empty;

        [BsonElement("order")]
        public Order Order { get; set; } = new Order();

        [BsonElement("refundStatus")]
        public string RefundStatus { get; set; } = string.Empty;

        [BsonElement("refundReasons")]
        public string RefundReasons { get; set; } = string.Empty;
    }
}
