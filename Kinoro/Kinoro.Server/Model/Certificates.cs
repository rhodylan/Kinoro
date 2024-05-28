using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Certificates
    {
        [BsonId]
        [BsonElement("certId")]
        public string CertId { get; set; } = string.Empty;

        [BsonElement("orderId")]
        public string OrderId { get; set; } = string.Empty;

        [BsonElement("custName")]
        public string CustName { get; set; } = string.Empty;

        [BsonElement("certImage")]
        public string CertImage { get; set; } = string.Empty;
    }
}
