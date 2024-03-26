using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Certificates
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string CertId { get; set; } = string.Empty;

        [BsonElement("orderId")]
        public Order Order { get; set; } = new Order();

        [BsonElement("custName")]
        public string CustName { get; set; } = string.Empty;
    }
}
