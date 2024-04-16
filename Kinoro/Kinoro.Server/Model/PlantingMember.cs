using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class PlantingMember
    {
        [BsonId]
        [BsonElement("memberID")]
        public string MemberId { get; set; } = String.Empty;

        [BsonElement("user")] //userId only
        public Auth User { get; set; } = new Auth();

        // [BsonElement("userID")] //from Auth
        // public string UserId { get; set; } = String.Empty;

        [BsonElement("orgID")] //from Organization
        public string OrgId { get; set; } = String.Empty;

        // [BsonElement("team")]
        // public PlantingTeam Team { get; set; } = new PlantingTeam();
        [BsonElement("teamID")] //from Team
        public string TeamId { get; set; } = string.Empty;

        [BsonElement("status")] //status as a leader of the team (i think result pending, approved, rejected, etc.)
        public string Status { get; set; } = String.Empty;

        [BsonElement("verifyResult")] //not sure what this is for (check if code correct or not?)
        public string VerifyResult { get; set; } = String.Empty;
    }
}
