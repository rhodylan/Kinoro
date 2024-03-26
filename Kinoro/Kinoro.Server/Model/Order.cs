using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Order
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string OrderId { get; set; } = string.Empty;

        [BsonElement("package")]
        public Package Package { get; set; } = new Package();

        [BsonElement("orderStatus")]
        public string OrderStatus { get; set; } = string.Empty;

        [BsonElement("quantity")]
        public int Quantity { get; set; }

        [BsonElement("totalPrice")]
        public double TotalPrice { get; set; }
    }
}
