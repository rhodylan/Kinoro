using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class OrganizationService : IOrganizationService
    {
        private readonly IMongoCollection<Organization> _organizations;

        public OrganizationService(IOrganizationCollectionSettings settings,IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _organizations = database.GetCollection<Organization>(settings.OrganizationCollectionName);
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

        //get organization by user id
        public Organization GetOrganizationByUserId(string id)
        {
            var getOrganization = _organizations.Find<Organization>(organization => organization.User.UserId == id).FirstOrDefault();

            return getOrganization;
        }

        public void RemoveOrganization(string id)
        {
            _organizations.DeleteOne(organization => organization.OrgId == id);
        }

        public Organization UpdateOrganization(string id, Organization organizationIn)
        {
            var existingOrganization = _organizations.Find<Organization>(organization => organization.OrgId == id).FirstOrDefault();

            if (existingOrganization == null)
            {
                _organizations.InsertOne(organizationIn);
            }

            // Check if the orgReferral value is different
            if (existingOrganization!.OrgReferral != organizationIn.OrgReferral)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgReferral", organizationIn.OrgReferral);

                _organizations.UpdateOne(filter, update);
            }

            // add planting team if any
            if (organizationIn.PlantingTeamIds.Count > 0)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("plantingTeamIds", organizationIn.PlantingTeamIds);

                _organizations.UpdateOne(filter, update);
            }

            //remove planting team if any
            if (organizationIn.PlantingTeamIds.Count == 0)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Unset("plantingTeamIds");

                _organizations.UpdateOne(filter, update);
            }

            return organizationIn;

            // _organizations.ReplaceOne(organization => organization.OrgId == id, organizationIn);
        }
    }
}
