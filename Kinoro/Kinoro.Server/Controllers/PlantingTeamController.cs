using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;
using System.Diagnostics.Contracts;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class PlantingTeamController : ControllerBase
    {
        private readonly IPlantingTeamService plantingTeamService;
        private readonly IOrganizationService organizationService;

        public PlantingTeamController(IPlantingTeamService plantingTeamService, IOrganizationService organizationService)
        {
            this.plantingTeamService = plantingTeamService;
            this.organizationService = organizationService;
        }

        [HttpGet]
        public ActionResult<List<PlantingTeam>> GetListPlantingTeam([FromQuery] string orgId)
        {
            return plantingTeamService.GetPlantingTeams(orgId);
        }

        [HttpGet("{id}")]
        public ActionResult<PlantingTeam> GetSinglePlantingTeam(string teamId)
        {
            var plantingTeam = plantingTeamService.GetPlantingTeam(teamId);

            if(plantingTeam == null)
            {
                return NotFound($"Planting Team with Id = {teamId} not found");
            }

            return plantingTeam;
        }

        [HttpPost]
        public ActionResult<PlantingTeam> Post([FromBody] PlantingTeam plantingTeam, [FromQuery] string orgId)
        {
            //pre-conditions
            Contract.Requires(plantingTeam != null);
            Contract.Requires(orgId != null);

            //logic to generate sequential team ID
            var lastPlantingTeam = plantingTeamService.GetPlantingTeams(orgId!).LastOrDefault();
            string numericPart = new string(lastPlantingTeam?.TeamId.Where(char.IsDigit).ToArray());
            var lastId = lastPlantingTeam == null ? 0 : int.Parse(numericPart);
            string newId = "PT" + (lastId + 1).ToString("000");

            plantingTeam!.TeamId = newId;

            //add planting team id to team id array in organization
            var organization = organizationService.GetOrganization(orgId!);
            organization.PlantingTeamIds.Add(newId);

            organizationService.UpdatePlantingTeamInOrganization(orgId!, organization);

            plantingTeamService.CreatePlantingTeam(plantingTeam);

            //post-conditions
            Contract.Ensures(plantingTeam.TeamId == newId);
            Contract.Assert(organization.PlantingTeamIds.Contains(newId));

            return Ok(new { message = "Planting Team created successfully.", plantingTeam });
        }

        [HttpPut("{teamId}")]
        public ActionResult Put(string teamId, [FromBody] PlantingTeam plantingTeam)
        {
            var existingPlantingTeam = plantingTeamService.GetPlantingTeam(teamId);

            if (existingPlantingTeam == null)
            {
                return NotFound($"Planting Team with Id = {teamId} not found");
            }

            plantingTeamService.UpdatePlantingTeam(teamId, plantingTeam);

            return Ok(new { message = "Planting Team updated successfully."});
        }

        [HttpDelete]
        public ActionResult Delete([FromQuery] string teamId)
        {
            var plantingTeam = plantingTeamService.GetPlantingTeam(teamId);

            if (plantingTeam == null)
            {
                return NotFound($"Planting Team with Id = {teamId} not found");
            }

            //remove planting team id from team id array in organization
            var organization = organizationService.GetOrganization(plantingTeam.OrgId);

            if (organization != null)
            {
                organization.PlantingTeamIds.Remove(teamId);
                organizationService.UpdateOrganization(organization.OrgId, organization);
            }

            plantingTeamService.RemovePlantingTeam(teamId);

            return NoContent();
        }
    }
}
