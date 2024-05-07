using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class PlantingTeamService : IPlantingTeamService
    {
        private readonly IMongoCollection<PlantingTeam> _plantingTeams;

        public PlantingTeamService(IPlantingTeamCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _plantingTeams = database.GetCollection<PlantingTeam>(settings.PlantingTeamCollectionName);
        }

        public PlantingTeam CreatePlantingTeam(PlantingTeam plantingTeam)
        {
            _plantingTeams.InsertOne(plantingTeam);

            return plantingTeam;
        }

        public PlantingTeam GetPlantingTeam(string id)
        {
            var getPlantingTeam = _plantingTeams.Find<PlantingTeam>(plantingTeam => plantingTeam.TeamId == id).FirstOrDefault();

            return getPlantingTeam;
        }
        
        //get all planting teams
        public List<PlantingTeam> GetAllPlantingTeams()
        {
            var listPlantingTeams = _plantingTeams.Find(plantingTeam => true).ToList();

            return listPlantingTeams;
        }

        public List<PlantingTeam> GetPlantingTeams(string orgId)
        {
            var listPlantingTeams = _plantingTeams.Find(plantingTeam => plantingTeam.OrgId == orgId).ToList();

            return listPlantingTeams;
        }

        public void RemovePlantingTeam(string id)
        {
            _plantingTeams.DeleteOne(plantingTeam => plantingTeam.TeamId == id);
        }

        public void UpdatePlantingTeam(string id, PlantingTeam plantingTeamIn)
        {
            var existingPlantingTeam = _plantingTeams.Find<PlantingTeam>(plantingTeam => plantingTeam.TeamId == id).FirstOrDefault();

            //check if the input is the same as the existing
            if (existingPlantingTeam.TeamName != plantingTeamIn.TeamName && plantingTeamIn.TeamName != null)
            {
                var filter = Builders<PlantingTeam>.Filter.Eq("_id", id);
                var teamNameUpdate = Builders<PlantingTeam>.Update.Set("teamName", plantingTeamIn.TeamName);

                _plantingTeams.UpdateOne(filter, teamNameUpdate);
            }

            if (existingPlantingTeam.TeamDesc != plantingTeamIn.TeamDesc && plantingTeamIn.TeamDesc != null)
            {
                var filter = Builders<PlantingTeam>.Filter.Eq("_id", id);
                var teamDescUpdate = Builders<PlantingTeam>.Update.Set("teamDesc", plantingTeamIn.TeamDesc);

                _plantingTeams.UpdateOne(filter, teamDescUpdate);
            }
            
            //add planting member to the team if any
            if (plantingTeamIn.PlantingMember.Count > 0)
            {
                var filter = Builders<PlantingTeam>.Filter.Eq("_id", id);
                var plantingMemberUpdate = Builders<PlantingTeam>.Update.Set("plantingMember", plantingTeamIn.PlantingMember);

                _plantingTeams.UpdateOne(filter, plantingMemberUpdate);
            }

            //remove planting member from the team if any
            if (plantingTeamIn.PlantingMember.Count == 0)
            {
                var filter = Builders<PlantingTeam>.Filter.Eq("_id", id);
                var plantingMemberUpdate = Builders<PlantingTeam>.Update.Set("plantingMember", plantingTeamIn.PlantingMember);

                _plantingTeams.UpdateOne(filter, plantingMemberUpdate);
            }
        }

        public void UpdateIsLeaderPlantingMemberInPlantingTeam(string teamId, string memberId, bool isLeader)
        {
            //get team
            var existingPlantingTeam = _plantingTeams.Find<PlantingTeam>(plantingTeam => plantingTeam.TeamId == teamId).FirstOrDefault();

            //get planting member in team
            var plantingMember = existingPlantingTeam.PlantingMember.Find(member => member.MemberId == memberId);

            //update isLeader
            plantingMember!.isLeader = isLeader;

            //update isLeader planting member
            var filter = Builders<PlantingTeam>.Filter.Eq("_id", teamId);
            var plantingMemberUpdate = Builders<PlantingTeam>.Update.Set("plantingMember", existingPlantingTeam.PlantingMember);

            _plantingTeams.UpdateOne(filter, plantingMemberUpdate);
        }

    }
}
