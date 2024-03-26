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

        public void Remove(string id)
        {
            _auths.DeleteOne(auth => auth.UserId == id);
        }

        public void Update(string id, Auth authIn)
        {
            _auths.ReplaceOne(auth => auth.UserId == id, authIn);
        }
    }
}
