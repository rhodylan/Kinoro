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

        [BsonElement("orgID")] //from Organization
        public string OrgId { get; set; } = String.Empty;

        [BsonElement("teamID")] //from Team
        public string TeamId { get; set; } = string.Empty;

        [BsonElement("status")] //status as a leader of the team
        public string Status { get; set; } = String.Empty;

        [BsonElement("isLeader")]
        public bool isLeader { get; set; } = false;
    }
}
