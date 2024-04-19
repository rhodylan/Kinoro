using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IPlantingTeamService
    {
        List<PlantingTeam> GetPlantingTeams(string orgId);
        PlantingTeam GetPlantingTeam(string id);
        PlantingTeam CreatePlantingTeam(PlantingTeam plantingTeam);
        void UpdatePlantingTeam(string id, PlantingTeam plantingTeamIn);
        void RemovePlantingTeam(string id);

    }
}
