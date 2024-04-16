using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Organization
    {
        [BsonId]
        [BsonElement("orgID")]
        public string OrgId { get; set; } = String.Empty;

        [BsonElement("user")]
        public Auth User { get; set; } = new Auth();

        [BsonElement("orgName")]
        public string OrgName { get; set; } = String.Empty;

        [BsonElement("orgEmail")]
        public string OrgEmail { get; set; } = String.Empty;

        [BsonElement("orgReferral")] //this need to be randomly generated
        public string OrgReferral { get; set; } = String.Empty;

        [BsonElement("orgContact")]
        public string OrgContact { get; set; } = String.Empty;

        [BsonElement("orgDesc")]
        public string OrgDesc { get; set; } = String.Empty;

        [BsonElement("plantingTeam")]
        public List<PlantingTeam> PlantingTeam { get; set; } = new List<PlantingTeam>();

        [BsonElement("orgDateCreated")]
        public string OrgDateCreated { get; set; } = String.Empty;

        [BsonElement("orgDateUpdated")]
        public string OrgDateUpdated { get; set; } = String.Empty;
    }
}
