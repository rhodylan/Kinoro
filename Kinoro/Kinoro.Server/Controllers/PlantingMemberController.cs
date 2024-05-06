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
        private readonly IPlantingTeamService plantingTeamService;
        private readonly IOrganizationService organizationService;
        private readonly IAuthService authService;
        private readonly IEmailService emailService;
        
        public PlantingMemberController(IPlantingMemberService plantingMemberService, IPlantingTeamService plantingTeamService, IOrganizationService organizationService, IAuthService authService, IEmailService emailService)
        {
            this.plantingMemberService = plantingMemberService;
            this.plantingTeamService = plantingTeamService;
            this.organizationService = organizationService;
            this.authService = authService;
            this.emailService = emailService;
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
            return plantingMemberService.GetPlantingMembers().FindAll(pm => pm.OrgId == orgId && pm.TeamId == string.Empty || pm.Status == "pending");
        }

        [HttpGet("team/{teamId}")]
        public ActionResult<List<PlantingMember>> GetPlantingMembersByTeamId(string teamId)
        {
            return plantingMemberService.GetPlantingMembers().FindAll(pm => pm.TeamId == teamId && pm.Status == "approved");
        }

        [HttpGet("{id}")]
        public ActionResult<PlantingMember> Get(string id)
        {
            var plantingMember = plantingMemberService.GetPlantingMemberByUserId(id);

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
            var user = authService.Get(existingPlantingMember.User.UserId);
            
            string subject = "Planting Member Request Approved";
            string body = "Dear user, you have been approved to become the planting member by your organization. Please contact your organization for more information. You may now join the organization's team. Thank you.";

            if (existingPlantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {id} not found");
            }

            //send email to user
            emailService.EmailUser(existingPlantingMember.User.Email, subject, body);

            //change user role to planting
            user.Role = "planting";
            authService.Update(user.UserId, user);

            plantingMember.User = user;

            plantingMemberService.UpdatePlantingMember(id, plantingMember);
            
            var latestPlantingMember = plantingMemberService.GetPlantingMember(id);
            
            //add the planting member to planting team
            var plantingTeam = plantingTeamService.GetPlantingTeam(plantingMember.TeamId);
            plantingTeam.PlantingMember.Add(latestPlantingMember);
            
            plantingTeamService.UpdatePlantingTeam(plantingMember.TeamId, plantingTeam);

            return NoContent();
        }

        [HttpPatch("{id}")]
        public ActionResult Patch(string id, [FromBody] PlantingMember plantingMember)
        {
            var existingPlantingMember = plantingMemberService.GetPlantingMember(id);

            if (existingPlantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {id} not found");
            }

            plantingMemberService.UpdatePlantingMember(id, plantingMember);

            return NoContent();
        }

        [HttpPatch("leader/{memberId}")]
        public ActionResult PatchLeader(string memberId, [FromBody] PlantingMember plantingMember)
        {
            var existingPlantingMember = plantingMemberService.GetPlantingMember(memberId);

            if (existingPlantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {memberId} not found");
            }

            plantingMemberService.UpdateLeaderOrMember(memberId, plantingMember);

            //update planting member isLeader in planting team
            plantingTeamService.UpdateIsLeaderPlantingMemberInPlantingTeam(existingPlantingMember.TeamId, memberId, plantingMember.isLeader);

            return NoContent();
        }

        [HttpPatch("remove/{memberId}")]
        public ActionResult RemovePlantingMemberFromPlantingTeam(string memberId){
            var plantingMember = plantingMemberService.GetPlantingMember(memberId);

            if (plantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {memberId} not found");
            }

            //remove planting member from planting team
            var plantingTeam = plantingTeamService.GetPlantingTeam(plantingMember.TeamId);
            plantingTeam.PlantingMember.RemoveAll(pm => pm.MemberId == memberId);

            plantingTeamService.UpdatePlantingTeam(plantingMember.TeamId, plantingTeam);

            //remove teamId in planting member
            plantingMember.TeamId = string.Empty;
            plantingMemberService.UpdatePlantingMember(memberId, plantingMember);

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

            //send email to user
            emailService.EmailUser(plantingMember.User.Email, subject, body);

            // update user role to user
            var user = authService.Get(plantingMember.User.UserId);
            user.Role = "user";
            authService.Update(user.UserId, user);

            plantingMemberService.RemovePlantingMember(memberId);

            return NoContent();
        }
    }
}
