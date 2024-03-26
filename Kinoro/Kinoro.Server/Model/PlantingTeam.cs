using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class PlantingTeam
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string TeamId { get; set; } = string.Empty;

        [BsonElement("organization")]
        public Organization Organization { get; set; } = new Organization();

        [BsonElement("teamName")]
        public string TeamName { get; set; } = string.Empty;

        [BsonElement("teamDesc")]
        public string TeamDesc { get; set; } = string.Empty;
    }
}
