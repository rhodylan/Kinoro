using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthController : ControllerBase
    {
        private readonly IAuthService authService;
        private readonly IEmailService emailService;
        private readonly IPlantingMemberService plantingMemberService;
        private readonly IPlantingTeamService plantingTeamService;

        public AuthController(IAuthService authService, IPlantingMemberService plantingMemberService, IPlantingTeamService plantingTeamService, IEmailService emailService)
        {
            this.authService = authService;
            this.plantingMemberService = plantingMemberService;
            this.plantingTeamService = plantingTeamService;
            this.emailService = emailService;
        }

        [HttpGet]
        public ActionResult<List<Auth>> Get()
        {
            return authService.Get();
        }

        [HttpGet("{id}")]
        public ActionResult<Auth> GetAuthId(string id)
        {
            var auth = authService.Get(id);

            if (auth == null)
            {
                return NotFound($"Auth with Id = {id} not found");
            }

            return auth;
        }

        [HttpPost("login")]
        public ActionResult<Auth> GetUserByEmailPassword([FromBody] Auth auths)
        {
            var auth = authService.GetByEmail(auths.Email);

            if (auth == null)
            {
                return Unauthorized(new { message = "Email is not registered. Please sign up." });
            }
            else if (auth.Password != auths.Password)
            {
                return Unauthorized(new { message = "Incorrect password." });
            }

            Auth response = new Auth
            {
                UserId = auth.UserId,
                Role = auth.Role,
            };

            return Ok(new { message = "Authentication successful." , response});
        }

        [HttpPost("recovery")]
        public ActionResult<Auth> GetUserByEmail([FromBody] Auth auths)
        {
            var auth = authService.GetByEmail(auths.Email);

            string subject= "Account Recovery";
            string body = "Dear user, you have requested to recover your account. Please follow the instructions provided in the email.";

            if (auth == null)
            {
                return NotFound(new { message = "User not found." });
            }

            emailService.EmailUser(auth.Email, subject, body);

            return Ok(new { message = "Recovery email sent." });
        }

        [HttpPost]
        public ActionResult<Auth> Post([FromBody] Auth auth)
        {
            var existingAuths = authService.Get();

            foreach (var currentUser in existingAuths){
                if (currentUser.Username == auth.Username)
                    return Conflict(new { message = "Username already exists." });
                if (currentUser.Email == auth.Email)
                    return Conflict(new { message = "Email already exists." });
            }

            //logic to generate sequential user ID
            var lastAuth = authService.Get().LastOrDefault();
            string numericPart = new string(lastAuth?.UserId.Where(char.IsDigit).ToArray());
            var lastId = lastAuth == null ? 0 : int.Parse(numericPart);
            string newId = "USR" + (lastId + 1).ToString("000");

            auth.UserId = newId;

            authService.Create(auth);

            return Ok(new { message = "User successfully created" });
        }

        [HttpPut("{id}")]
        public ActionResult Put(string id, [FromBody] Auth auth)
        {
            var existingAuth = authService.Get(id);

            if (existingAuth == null)
            {
                return NotFound($"Auth with Id = {id} not found");
            }

            authService.Update(id, auth);

            return NoContent();
        }

        [HttpPatch("{userId}")]
        public ActionResult Patch(string userId, [FromBody] Auth auth, [FromQuery] string memberId, [FromQuery] string teamId)
        {
            var existingAuth = authService.Get(userId);

            if (existingAuth == null)
            {
                return NotFound($"Auth with Id = {userId} not found");
            }

            authService.Update(userId, auth);

            //get the latest auth
            var latestAuth = authService.Get(userId);

            //update planting member
            var plantingMember = plantingMemberService.GetPlantingMember(memberId);
            plantingMember.User = latestAuth;
            plantingMemberService.UpdatePlantingMember(memberId, plantingMember);

            //update planting team
            var plantingTeam = plantingTeamService.GetPlantingTeam(teamId);

            //in planting team, check which planting member has the same memberId
            foreach (var member in plantingTeam.PlantingMember)
            {
                if (member.MemberId == memberId)
                {
                    member.User = latestAuth;
                }
            }
            plantingTeamService.UpdatePlantingTeam(teamId, plantingTeam);

            return NoContent();
        }

        [HttpDelete("{id}")]
        public ActionResult Delete(string id)
        {
            var auth = authService.Get(id);

            if (auth == null)
            {
                return NotFound($"Auth with Id = {id} not found");
            }

            authService.Remove(id);

            return NoContent();
        }
    }
}
