using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IPlantingTeamService
    {
        List<PlantingTeam> GetAllPlantingTeams();
        List<PlantingTeam> GetPlantingTeams(string orgId);
        PlantingTeam GetPlantingTeam(string id);
        PlantingTeam CreatePlantingTeam(PlantingTeam plantingTeam);
        void UpdatePlantingTeam(string id, PlantingTeam plantingTeamIn);
        void UpdateIsLeaderPlantingMemberInPlantingTeam(string teamId, string memberId, bool isLeader);
        void RemovePlantingTeam(string id);

    }
}
