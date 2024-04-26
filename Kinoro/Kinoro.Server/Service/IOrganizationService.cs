using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IOrganizationService
    {
        List<Organization> GetOrganizations();
        Organization GetOrganization(string id);
        Organization CreateOrganization(Organization organization);
        Organization GetOrganizationByUserId(string id);
        Organization CreateReferralCode(string id, Organization organizationIn);
        Organization UpdateOrganization(string id, Organization organizationIn);
        void UpdatePlantingTeamInOrganization(string id, Organization organizationIn);
        void RemoveOrganization(string id);
    }
}
