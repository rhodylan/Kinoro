using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class OrganizationController : ControllerBase
    {
        private readonly IOrganizationService organizationService;
        private readonly IAuthService authService;

        public OrganizationController(IOrganizationService organizationService, IAuthService authService)
        {
            this.organizationService = organizationService;
            this.authService = authService;
        }

        [HttpGet]
        public ActionResult<List<Organization>> Get()
        {
            return organizationService.GetOrganizations();
        }

        [HttpGet("{id}")]
        public ActionResult<Organization> Get(string id)
        {
            // var organization = organizationService.GetOrganization(id);
            var organization = organizationService.GetOrganizationByUserId(id);

            if (organization == null)
            {
                return NotFound($"Organization with Id = {id} not found");
            }

            return organization;
        }

        [HttpPost]
        public ActionResult<Organization> Post([FromBody] Organization organization, [FromQuery] string userId)
        {
            //equalize the current user to the organization user
            var user = authService.Get(userId);

            //change the user role to organization
            user.Role = "organization";
            authService.Update(userId, user);
            
            organization.User = user;
            
            //set the date created
            organization.OrgDateCreated = DateTime.Now.ToString("dd-MM-yyyy");

            //set org date updated to no value
            organization.OrgDateUpdated = "";

            //set org referral to empty
            organization.OrgReferral = "";

            //logic to generate sequential organization ID
            var lastOrg = organizationService.GetOrganizations().LastOrDefault();
            string numericPart = new string(lastOrg?.OrgId.Where(char.IsDigit).ToArray());
            var lastId = lastOrg == null ? 0 : int.Parse(numericPart);
            string newId = "ORG" + (lastId + 1).ToString("000");

            organization.OrgId = newId;

            organizationService.CreateOrganization(organization);

            return Ok(new { message = "Organization successfully created" });
        }

        [HttpPut("{id}")]
        public ActionResult Put(string id, [FromBody] Organization organization)
        {
            var existingOrganization = organizationService.GetOrganization(id);

            if (existingOrganization == null)
            {
                return NotFound($"Organization with Id = {id} not found");
            }

            // Update only the fields that are allowed to be modified
            existingOrganization.OrgReferral = organization.OrgReferral;

            organizationService.CreateReferralCode(id, organization);

            return Ok(new { message = "Organization successfully updated" });
        }

        [HttpPatch("{orgId}")]
        public ActionResult Patch(string orgId, [FromBody] Organization organization){
            var existingOrganization = organizationService.GetOrganization(orgId);

            if (existingOrganization == null)
            {
                return NotFound($"Organization with Id = {orgId} not found");
            }

            // Update only the fields that are allowed to be modified
            existingOrganization.PlantingTeamIds = organization.PlantingTeamIds;

            //update the auth if user changed value
            authService.Update(existingOrganization.User.UserId, organization.User);

            //update the org date
            organization.OrgDateUpdated = DateTime.Now.ToString("dd-MM-yyyy");

            organizationService.UpdateOrganization(orgId, organization);

            return Ok(new { message = "Organization successfully updated" });
        }

        [HttpDelete("{id}")]
        public ActionResult Delete(string id)
        {
            var organization = organizationService.GetOrganization(id);

            if (organization == null)
            {
                return NotFound($"Organization with Id = {id} not found");
            }

            organizationService.RemoveOrganization(id);

            return NoContent();
        }
    }
}
