using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class PlantingTeam
    {
        [BsonId]
        [BsonElement("teamID")]
        public string TeamId { get; set; } = string.Empty;

        [BsonElement("orgID")] //would rather save only the orgID
        public string OrgId { get; set; } = String.Empty;

        [BsonElement("teamName")]
        public string TeamName { get; set; } = string.Empty;

        [BsonElement("teamDesc")]
        public string TeamDesc { get; set; } = string.Empty;

        [BsonElement("plantingMember")]
        public List<PlantingMember> PlantingMember { get; set; } = new List<PlantingMember>();
    }
}
