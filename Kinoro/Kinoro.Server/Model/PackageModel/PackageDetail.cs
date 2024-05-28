using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model.PackageModel
{
    [BsonIgnoreExtraElements]
    public class PackageDetail
    {
        [BsonElement("package")]
        public Package Package { get; set; } = new Package();

        [BsonElement("quantity")]
        public int Quantity { get; set; }
    }
}
