using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model.PackageModel
{
    [BsonIgnoreExtraElements]
    public class Package
    {
        [BsonId]
        [BsonElement("packId")]
        public string PackId { get; set; } = String.Empty;

        [BsonElement("orgId")]
        public string OrgId { get; set; } = String.Empty;

        [BsonElement("packName")]
        public string PackName { get; set; } = String.Empty;

        [BsonElement("packDesc")]
        public string PackDesc { get; set; } = String.Empty;

        [BsonElement("packPrice")]
        public double PackPrice { get; set; }

        [BsonElement("numOfTree")]
        public int NumOfTree { get; set; }
    }
}
