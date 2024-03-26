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
        public OrganizationController(IOrganizationService organizationService)
        {
            this.organizationService = organizationService;
        }

        [HttpGet]
        public ActionResult<List<Organization>> Get()
        {
            return organizationService.GetOrganizations();
        }

        [HttpGet("{id}")]
        public ActionResult<Organization> Get(string id)
        {
            var organization = organizationService.GetOrganization(id);

            if (organization == null)
            {
                return NotFound($"Organization with Id = {id} not found");
            }

            return organization;
        }

        [HttpPost]
        public ActionResult<Organization> Post([FromBody] Organization organization)
        {
            organizationService.CreateOrganization(organization);

            return CreatedAtRoute(nameof(Get), new { id = organization.OrgId }, organization);
        }

        [HttpPut("{id}")]
        public ActionResult Put(string id, [FromBody] Organization organization)
        {
            var existingOrganization = organizationService.GetOrganization(id);

            if (existingOrganization == null)
            {
                return NotFound($"Organization with Id = {id} not found");
            }

            organizationService.UpdateOrganization(id, organization);

            return NoContent();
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
