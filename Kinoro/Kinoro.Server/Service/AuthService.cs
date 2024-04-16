using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MailKit.Net.Smtp;
using MimeKit;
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

        public void EmailUser(string recipientEmail)
        {
            var message = new MimeMessage();
            message.From.Add(new MailboxAddress("Kinoro", "kinorouser@gmail.com"));
            message.To.Add(new MailboxAddress("", recipientEmail));
            message.Subject = "Account Recovery";
            message.Body = new TextPart("plain")
            {
                Text = "Dear user, you have requested to recover your account. Please follow the instructions provided in the email."
            };

            using (var client = new SmtpClient())
            {
                client.Connect("smtp.gmail.com", 587, false);
                client.Authenticate("brendandylan9@gmail.com", "bkluzwdspwhdigrq");
                client.Send(message);
                client.Disconnect(true);
            }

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
