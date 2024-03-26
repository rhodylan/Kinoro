using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Auth
    {
        [BsonId]
        [BsonElement("userID")]
        public string UserId { get; set; } = String.Empty;

        [BsonElement("fullname")]
        public string Fullname { get; set; } = String.Empty;

        [BsonElement("username")]
        public string Username { get; set; } = String.Empty;

        [BsonElement("email")]
        public string Email { get; set; } = String.Empty;

        [BsonElement("password")]
        public string Password { get; set; } = String.Empty;

        [BsonElement("role")] //role for user (staff or planting team)
        public string Role { get; set; } = String.Empty;

        [BsonElement("contactNum")]
        public string ContactNum { get; set; } = String.Empty;
    }
}
