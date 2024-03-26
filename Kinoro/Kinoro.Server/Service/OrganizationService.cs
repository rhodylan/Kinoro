using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class OrganizationService : IOrganizationService
    {
        private readonly IMongoCollection<Organization> _organizations;

        public OrganizationService(IAuthCollectionSettings settings,IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _organizations = database.GetCollection<Organization>(settings.AuthCollectionName);
        }
        public Organization CreateOrganization(Organization organization)
        {
            _organizations.InsertOne(organization);

            return organization;
        }
       public List<Organization> GetOrganizations()
        {
            var listOrganizations = _organizations.Find(organization => true).ToList();

            return listOrganizations;
        }
        public Organization GetOrganization(string id)
        {
            var getOrganization = _organizations.Find<Organization>(organization => organization.OrgId == id).FirstOrDefault();

            return getOrganization;
        }
        public void RemoveOrganization(string id)
        {
            _organizations.DeleteOne(organization => organization.OrgId == id);
        }

        public void UpdateOrganization(string id, Organization organizationIn)
        {
            _organizations.ReplaceOne(organization => organization.OrgId == id, organizationIn);
        }
    }
}
