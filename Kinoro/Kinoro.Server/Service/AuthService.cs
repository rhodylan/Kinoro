using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class AuthService : IAuthService
    {
        private readonly IMongoCollection<Auth> _auths;

        public AuthService(IAuthCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _auths = database.GetCollection<Auth>(settings.AuthCollectionName);
        }
        public Auth Create(Auth auth)
        {
            _auths.InsertOne(auth);

            return auth;
        }

        public List<Auth> Get()
        {
            var listAuths = _auths.Find(auth => true).ToList();

            return listAuths;
        }

        public Auth Get(string id)
        {
            var getAuth = _auths.Find<Auth>(auth => auth.UserId == id).FirstOrDefault();

            return getAuth;
        }

        public Auth GetByEmail(string email)
        {
            var getAuth = _auths.Find<Auth>(auth => auth.Email == email).FirstOrDefault();

            return getAuth;
        }

        public void Remove(string id)
        {
            _auths.DeleteOne(auth => auth.UserId == id);
        }

        public void Update(string id, Auth authIn)
        {
            var existingAuth = _auths.Find<Auth>(auth => auth.UserId == id).FirstOrDefault();

            if (existingAuth == null)
            {
                _auths.InsertOne(authIn);
            }

            // Check if the role value is different
            if (!string.IsNullOrEmpty(authIn.Role) && (existingAuth!.Role != authIn.Role))
            {
                var filter = Builders<Auth>.Filter.Eq("_id", id);
                var update = Builders<Auth>.Update.Set("role", authIn.Role);

                _auths.UpdateOne(filter, update);
            }

            // Check if the fullname value is different
            if (!string.IsNullOrEmpty(authIn.Fullname) && (existingAuth!.Fullname != authIn.Fullname))
            {
                var filter = Builders<Auth>.Filter.Eq("_id", id);
                var update = Builders<Auth>.Update.Set("fullname", authIn.Fullname);

                _auths.UpdateOne(filter, update);
            }

            // Check if the email value is different
            if (!string.IsNullOrEmpty(authIn.Email) && (existingAuth!.Email != authIn.Email))
            {
                var filter = Builders<Auth>.Filter.Eq("_id", id);
                var update = Builders<Auth>.Update.Set("email", authIn.Email);

                _auths.UpdateOne(filter, update);
            }

            // Check if the contactNum value is different
            if (!string.IsNullOrEmpty(authIn.ContactNum) && (existingAuth!.ContactNum != authIn.ContactNum))
            {
                var filter = Builders<Auth>.Filter.Eq("_id", id);
                var update = Builders<Auth>.Update.Set("contactNum", authIn.ContactNum);

                _auths.UpdateOne(filter, update);
            }

            // Check if username value is different
            if (!string.IsNullOrEmpty(authIn.Username) && (existingAuth!.Username != authIn.Username))
            {
                var filter = Builders<Auth>.Filter.Eq("_id", id);
                var update = Builders<Auth>.Update.Set("username", authIn.Username);

                _auths.UpdateOne(filter, update);
            }

            // Check if the password value is different
            // if (existingAuth!.Password != authIn.Password)
            // {
            //     var filter = Builders<Auth>.Filter.Eq("_id", id);
            //     var update = Builders<Auth>.Update.Set("password", authIn.Password);

            //     _auths.UpdateOne(filter, update);
            // }

        }
    }
}
