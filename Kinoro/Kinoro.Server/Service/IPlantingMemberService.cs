using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IPlantingMemberService
    {
        List<PlantingMember> GetPlantingMembers();
        PlantingMember GetPlantingMember(string id);
        PlantingMember CreatePlantingMember(PlantingMember plantingMember);
        void UpdatePlantingMember(string id, PlantingMember plantingMemberIn);
        void RemovePlantingMember(string id);
    }
}
