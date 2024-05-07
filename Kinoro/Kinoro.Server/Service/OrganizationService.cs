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

        public Organization CreateReferralCode(string id, Organization organizationIn)
        {
            var existingOrganization = _organizations.Find<Organization>(organization => organization.OrgId == id).FirstOrDefault();

            if (existingOrganization == null)
            {
                _organizations.InsertOne(organizationIn);
            }

            // Check if the orgReferral value is different
            if ((existingOrganization!.OrgReferral != organizationIn.OrgReferral) && organizationIn.OrgReferral != null)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgReferral", organizationIn.OrgReferral);

                _organizations.UpdateOne(filter, update);
            }

            return organizationIn;
        }

        public Organization UpdateOrganization(string id, Organization organizationIn)
        {
            var existingOrganization = _organizations.Find<Organization>(organization => organization.OrgId == id).FirstOrDefault();

            if (existingOrganization == null)
            {
                _organizations.InsertOne(organizationIn);
            }

            //Check if the orgName value is different
            if ((existingOrganization!.OrgName != organizationIn.OrgName) && !string.IsNullOrEmpty(organizationIn.OrgName))
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgName", organizationIn.OrgName);

                _organizations.UpdateOne(filter, update);
            }

            // Check if the orgDesc value is different
            if (existingOrganization!.OrgDesc != organizationIn.OrgDesc)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgDesc", organizationIn.OrgDesc);

                _organizations.UpdateOne(filter, update);
            }

            // Check if the orgContact value is different
            if ((existingOrganization!.OrgContact != organizationIn.OrgContact) && !string.IsNullOrEmpty(organizationIn.OrgContact))
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgContact", organizationIn.OrgContact);

                _organizations.UpdateOne(filter, update);
            }

            // Check if the orgEmail value is different
            if ((existingOrganization!.OrgEmail != organizationIn.OrgEmail) && !string.IsNullOrEmpty(organizationIn.OrgEmail))
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgEmail", organizationIn.OrgEmail);

                _organizations.UpdateOne(filter, update);
            }

            // update organization updated date
            if (existingOrganization!.OrgDateUpdated != organizationIn.OrgDateUpdated)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("orgDateUpdated", organizationIn.OrgDateUpdated);

                _organizations.UpdateOne(filter, update);
            }

            if (organizationIn.User != null){
                // update user fullname in organization
                if ((existingOrganization!.User.Fullname != organizationIn.User.Fullname) && !string.IsNullOrEmpty(organizationIn.User.Fullname))
                {
                    var filter = Builders<Organization>.Filter.Eq("_id", id);
                    var update = Builders<Organization>.Update.Set("user.fullname", organizationIn.User.Fullname);

                    _organizations.UpdateOne(filter, update);
                }

                // update user username in organization
                if ((existingOrganization.User.Username != organizationIn.User.Username) && !string.IsNullOrEmpty(organizationIn.User.Username))
                {
                    var filter = Builders<Organization>.Filter.Eq("_id", id);
                    var update = Builders<Organization>.Update.Set("user.username", organizationIn.User.Username);

                    _organizations.UpdateOne(filter, update);
                }

                // update user email in organization
                if ((existingOrganization.User.Email != organizationIn.User.Email) && !string.IsNullOrEmpty(organizationIn.User.Email))
                {
                    var filter = Builders<Organization>.Filter.Eq("_id", id);
                    var update = Builders<Organization>.Update.Set("user.email", organizationIn.User.Email);

                    _organizations.UpdateOne(filter, update);
                }

                // update user contact num in organization
                if ((existingOrganization.User.ContactNum != organizationIn.User.ContactNum) && !string.IsNullOrEmpty(organizationIn.User.ContactNum))
                {
                    var filter = Builders<Organization>.Filter.Eq("_id", id);
                    var update = Builders<Organization>.Update.Set("user.contactNum", organizationIn.User.ContactNum);

                    _organizations.UpdateOne(filter, update);
                }
            }

            return organizationIn;

            // _organizations.ReplaceOne(organization => organization.OrgId == id, organizationIn);
        }

        public void UpdatePlantingTeamInOrganization(string id, Organization organizationIn)
        {
            var existingOrganization = _organizations.Find<Organization>(organization => organization.OrgId == id).FirstOrDefault();

            if (existingOrganization == null)
            {
                _organizations.InsertOne(organizationIn);
            }

            //add planting team if any
            if (organizationIn.PlantingTeamIds.Count > 0)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Set("plantingTeamIds", organizationIn.PlantingTeamIds);

                _organizations.UpdateOne(filter, update);
            }

            //remove planting team if any
            if (organizationIn.PlantingTeamIds.Count == 0 && organizationIn.PlantingTeamIds != null)
            {
                var filter = Builders<Organization>.Filter.Eq("_id", id);
                var update = Builders<Organization>.Update.Unset("plantingTeamIds");

                _organizations.UpdateOne(filter, update);
            }
        }
    }
}
