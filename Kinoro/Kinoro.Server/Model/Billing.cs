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

        [BsonElement("order")]
        public Order Order { get; set; } = new Order();
    }
}
