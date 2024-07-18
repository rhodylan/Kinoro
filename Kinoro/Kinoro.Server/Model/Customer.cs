using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Customer
    {
        [BsonId]
        [BsonElement("custId")]
        public string CustId { get; set; } = string.Empty;

        [BsonElement("custName")]
        public string CustName { get; set; } = string.Empty;

        [BsonElement("custEmail")]
        public string CustEmail { get; set; } = string.Empty;
    }
}
