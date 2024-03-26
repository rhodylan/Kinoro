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
        
        public PlantingMemberController(IPlantingMemberService plantingMemberService)
        {
            this.plantingMemberService = plantingMemberService;
        }

        [HttpGet]
        public ActionResult<List<PlantingMember>> Get()
        {
            return plantingMemberService.GetPlantingMembers();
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
        public ActionResult<PlantingMember> Post([FromBody] PlantingMember plantingMember)
        {
            plantingMemberService.CreatePlantingMember(plantingMember);

            return CreatedAtRoute(nameof(Get), new { id = plantingMember.MemberId }, plantingMember);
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

        [HttpDelete("{id}")]
        public ActionResult Delete(string id)
        {
            var plantingMember = plantingMemberService.GetPlantingMember(id);

            if (plantingMember == null)
            {
                return NotFound($"PlantingMember with Id = {id} not found");
            }

            plantingMemberService.RemovePlantingMember(id);

            return NoContent();
        }
    }
}
