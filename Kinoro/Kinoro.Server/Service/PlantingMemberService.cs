using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MailKit.Net.Smtp;
using MimeKit;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class PlantingMemberService : IPlantingMemberService
    {
        private readonly IMongoCollection<PlantingMember> _plantingMembers;

        public PlantingMemberService(IPlantingMemberCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _plantingMembers = database.GetCollection<PlantingMember>(settings.PlantingMemberCollectionName);
        }

        public PlantingMember CreatePlantingMember(PlantingMember plantingMember)
        {
            _plantingMembers.InsertOne(plantingMember);

            return plantingMember;
        }
        public List<PlantingMember> GetPlantingMembers()
        {
            var listPlantingMembers = _plantingMembers.Find(plantingMember => true).ToList();

            return listPlantingMembers;
        }

        public PlantingMember GetPlantingMember(string id)
        {
            var getPlantingMember = _plantingMembers.Find<PlantingMember>(plantingMember => plantingMember.MemberId == id).FirstOrDefault();

            return getPlantingMember;
        }

        public void RemovePlantingMember(string id)
        {
            _plantingMembers.DeleteOne(plantingMember => plantingMember.MemberId == id);
        }

        public void UpdatePlantingMember(string id, PlantingMember plantingMemberIn)
        {
            _plantingMembers.ReplaceOne(plantingMember => plantingMember.MemberId == id, plantingMemberIn);
        }

        public void EmailUser(string recipientEmail, string subject, string body)
        {
            var message = new MimeMessage();
            message.From.Add(new MailboxAddress("Kinoro", "kinorouser@gmail.com"));
            message.To.Add(new MailboxAddress("", recipientEmail));
            message.Subject = subject;
            message.Body = new TextPart("plain")
            {
                Text = body,
            };

            using (var client = new SmtpClient())
            {
                client.Connect("smtp.gmail.com", 587, false);
                client.Authenticate("brendandylan9@gmail.com", "bkluzwdspwhdigrq");
                client.Send(message);
                client.Disconnect(true);
            }
        }
    }
}
