using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IOrganizationService
    {
        List<Organization> GetOrganizations();
        Organization GetOrganization(string id);
        Organization CreateOrganization(Organization organization);
        void UpdateOrganization(string id, Organization organizationIn);
        void RemoveOrganization(string id);
    }
}
