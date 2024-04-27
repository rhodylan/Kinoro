using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MailKit.Net.Smtp;
using MimeKit;
using MongoDB.Driver;
using System.Diagnostics.Contracts;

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

        public PlantingMember GetPlantingMemberByUserId(string userId){
            var getPlantingMember = _plantingMembers.Find<PlantingMember>(plantingMember => plantingMember.User.UserId == userId).FirstOrDefault();

            return getPlantingMember;
        }

        public void RemovePlantingMember(string id)
        {
            _plantingMembers.DeleteOne(plantingMember => plantingMember.MemberId == id);
        }

        public void UpdatePlantingMember(string id, PlantingMember plantingMemberIn)
        {
            //pre-conditions
            //Contract.Requires(plantingMemberIn != null);
            //Contract.Assert(plantingMemberIn?.MemberId == id);

            var existingPlantingMember = _plantingMembers.Find<PlantingMember>(plantingMember => plantingMember.MemberId == id).FirstOrDefault();

            //check if there the teamId is different
            if (existingPlantingMember.TeamId != plantingMemberIn.TeamId)
            {
                var filter = Builders<PlantingMember>.Filter.Eq("_id", id);
                var teamIdUpdate = Builders<PlantingMember>.Update.Set("teamID", plantingMemberIn.TeamId);

                _plantingMembers.UpdateOne(filter, teamIdUpdate);
            }

            //check the status of the planting member
            if (existingPlantingMember.Status != plantingMemberIn.Status)
            {
                var filter = Builders<PlantingMember>.Filter.Eq("_id", id);
                var statusUpdate = Builders<PlantingMember>.Update.Set("status", plantingMemberIn.Status);

                _plantingMembers.UpdateOne(filter, statusUpdate);
            }

            if (existingPlantingMember.User != plantingMemberIn.User){
                
                var filter = Builders<PlantingMember>.Filter.Eq("_id", id);
                var userUpdate = Builders<PlantingMember>.Update.Set("user", plantingMemberIn.User);

                _plantingMembers.UpdateOne(filter, userUpdate);
            }

            // _plantingMembers.ReplaceOne(plantingMember => plantingMember.MemberId == id, plantingMemberIn);

            //post-conditions
            //Contract.Ensures(plantingMemberIn.TeamId == existingPlantingMember.TeamId);
            //Contract.Ensures(plantingMemberIn.Status == existingPlantingMember.Status);
        }

        public void UpdateLeaderOrMember(string memberId, PlantingMember plantingMemberIn) {
            var existingPlantingMember = _plantingMembers.Find<PlantingMember>(plantingMember => plantingMember.MemberId == memberId).FirstOrDefault();

            //check if the input is the same as the existing
            if (existingPlantingMember.isLeader != plantingMemberIn.isLeader)
            {
                var filter = Builders<PlantingMember>.Filter.Eq("_id", memberId);
                var isLeaderUpdate = Builders<PlantingMember>.Update.Set("isLeader", plantingMemberIn.isLeader);

                _plantingMembers.UpdateOne(filter, isLeaderUpdate);
            }
        }

        public void UpdateTeamIdPlantingMember(string memberId, PlantingMember plantingMemberIn)
        {
            var existingPlantingMember = _plantingMembers.Find<PlantingMember>(plantingMember => plantingMember.MemberId == memberId).FirstOrDefault();

            //check if the input is the same as the existing
            if (existingPlantingMember.TeamId != plantingMemberIn.TeamId)
            {
                var filter = Builders<PlantingMember>.Filter.Eq("_id", memberId);
                var teamIdUpdate = Builders<PlantingMember>.Update.Set("teamID", plantingMemberIn.TeamId);

                _plantingMembers.UpdateOne(filter, teamIdUpdate);
            }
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
