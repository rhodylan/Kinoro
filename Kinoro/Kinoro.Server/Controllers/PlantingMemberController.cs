using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class PlantingMemberController : ControllerBase
    {
        private readonly IPlantingMemberService plantingMemberService;
        private readonly IOrganizationService organizationService;
        private readonly IAuthService authService;
        
        public PlantingMemberController(IPlantingMemberService plantingMemberService, IOrganizationService organizationService, IAuthService authService)
        {
            this.plantingMemberService = plantingMemberService;
            this.organizationService = organizationService;
            this.authService = authService;
        }

        [HttpGet]
        public ActionResult<List<PlantingMember>> Get()
        {
            return plantingMemberService.GetPlantingMembers();
        }

        [HttpGet("unassigned")]
        public ActionResult<List<PlantingMember>> GetUnassignedPlantingMembers([FromQuery]
        string orgId)
        {
            //return only planting members that are not yet assigned to a team but request to join the organization
            return plantingMemberService.GetPlantingMembers().FindAll(pm => pm.OrgId == orgId && pm.TeamId == string.Empty);
        }

        [HttpGet("{id}")]
        public ActionResult<PlantingMember> Get(string id)
        {
            var plantingMember = plantingMemberService.GetPlantingMember(id);

            if (plantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {id} not found");
            }

            return plantingMember;
        }

        [HttpPost]
        public ActionResult<PlantingMember> Post([FromBody] Organization organization, [FromQuery] string userId)
        {
            //assign a new planting member
            var plantingMember = new PlantingMember();

            //get all organization and check if any organization has the same orgReferral
            var org = organizationService.GetOrganizations().Find(o => o.OrgReferral == organization.OrgReferral);

            //if orgReferral is not found, return error
            if (org == null)
            {
                return BadRequest(new { message = "Organization referral not found." });
            }

            plantingMember.OrgId = org.OrgId;
            
            //equalize the current user to the planting member user
            var user = authService.Get(userId);
            plantingMember.User = user;
            //plantingMember.UserId = userId;

            //set status to pending
            plantingMember.Status = "pending";

            //logic to generate sequential planting member ID
            var lastMember = plantingMemberService.GetPlantingMembers().LastOrDefault();
            string numericPart = new string(lastMember?.MemberId.Where(char.IsDigit).ToArray());
            var lastId = lastMember == null ? 0 : int.Parse(numericPart);
            string newId = "PM" + (lastId + 1).ToString("000");

            plantingMember.MemberId = newId;

            plantingMemberService.CreatePlantingMember(plantingMember);

            return Ok(new { message = "Volunteer request successfully submitted. Please wait for organization approval in the coming days." });
        }

        [HttpPut("{id}")]
        public ActionResult Put(string id, [FromBody] PlantingMember plantingMember)
        {
            var existingPlantingMember = plantingMemberService.GetPlantingMember(id);

            if (existingPlantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {id} not found");
            }

            plantingMemberService.UpdatePlantingMember(id, plantingMember);

            return NoContent();
        }

        [HttpDelete]
        public ActionResult Delete([FromQuery] string memberId)
        {
            var plantingMember = plantingMemberService.GetPlantingMember(memberId);

            string subject = "Planting Member Request Rejected";
            string body = "Dear user, you have been rejected to become the planting member by your organization. Please contact your organization for more information. You may request once again to join the organization. Thank you.";

            if (plantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {memberId} not found");
            }

            plantingMemberService.EmailUser(plantingMember.User.Email, subject, body);

            plantingMemberService.RemovePlantingMember(memberId);

            return NoContent();
        }
    }
}
