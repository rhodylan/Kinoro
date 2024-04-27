using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IPlantingMemberService
    {
        List<PlantingMember> GetPlantingMembers();
        PlantingMember GetPlantingMember(string id);
        PlantingMember GetPlantingMemberByUserId(string userId);
        PlantingMember CreatePlantingMember(PlantingMember plantingMember);
        void UpdatePlantingMember(string id, PlantingMember plantingMemberIn);
        void UpdateLeaderOrMember(string memberId, PlantingMember plantingMemberIn);
        void EmailUser(string recipientEmail, string subject, string body);
        void RemovePlantingMember(string id);
    }
}
