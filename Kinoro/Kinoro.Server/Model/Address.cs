using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Address
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string AddressId { get; set; } = string.Empty;

        [BsonElement("addressLine")]
        public string AddressLine { get; set; } = string.Empty;

        [BsonElement("country")]
        public string Country { get; set; } = string.Empty;

        [BsonElement("postcode")]
        public string Postcode { get; set; } = string.Empty;

        [BsonElement("state")]
        public string State { get; set; } = string.Empty;
    }
}
