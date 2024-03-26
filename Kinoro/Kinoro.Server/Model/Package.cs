using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Package
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string PackId { get; set; } = string.Empty;

        [BsonElement("orgId")]
        public Organization Organization { get; set; } = new Organization();

        [BsonElement("packName")]
        public string PackName { get; set; } = string.Empty;

        [BsonElement("packDesc")]
        public string PackDesc { get; set; } = string.Empty;

        [BsonElement("packPrice")]
        public double PackPrice { get; set; }

        [BsonElement("numOfTree")]
        public int NumOfTree { get; set; }
    }
}
