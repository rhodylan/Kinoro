using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class PlantingMember
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string MemberId { get; set; } = String.Empty;

        [BsonElement("user")]
        public Auth User { get; set; } = new Auth();

        [BsonElement("team")]
        public PlantingTeam Team { get; set; } = new PlantingTeam();

        [BsonElement("status")] //status as a leader of the team
        public bool Status { get; set; }

        [BsonElement("verifyResult")] //not sure what this is for
        public string VerifyResult { get; set; } = String.Empty;
    }
}
