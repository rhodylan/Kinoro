using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class PackageController : ControllerBase
    {
        private readonly IPackageService packageService;

        public PackageController(IPackageService packageService)
        {
            this.packageService = packageService;
        }

        [HttpGet]
        public ActionResult<List<Package>> GetPackagesByOrgId([FromQuery] string orgId)
        {
            return packageService.GetAllPackageByOrgID(orgId);
        }

        [HttpGet("{id}")]
        public ActionResult<Package> GetPackageByPackId(string packId)
        {
            var package = packageService.GetPackageByPackId(packId);

            if (package == null)
            {
                return NotFound($"Package with Id = {packId} not found");
            }

            return package;
        }

        [HttpPost]
        public ActionResult<Package> Post([FromBody] Package package)
        {
            //logic to generate sequential package ID
            var lastPackage = packageService.GetAllPackageByOrgID(package.OrgId).LastOrDefault();
            string numericPart = new string(lastPackage?.PackId.Where(char.IsDigit).ToArray());
            var lastId = lastPackage == null ? 0 : int.Parse(numericPart);
            string newId = "PK" + (lastId + 1).ToString("000");

            package.PackId = newId;

            packageService.AddPackage(package);

            return Ok(new {message = "Package created successfully.", package });
        }

        [HttpPut("{packId}")]
        public ActionResult Put(string packId, [FromBody] Package package)
        {
            var existingPackage = packageService.GetPackageByPackId(packId);

            if (existingPackage == null)
            {
                return NotFound($"Package with Id = {packId} not found");
            }

            packageService.UpdatePackageByPackId(packId, package);

            return Ok(new { message = "Package updated successfully." });
        }

        [HttpDelete("{packId}")]
        public ActionResult Delete(string packId)
        {
            var package = packageService.GetPackageByPackId(packId);

            if (package == null)
            {
                return NotFound($"Package with Id = {packId} not found");
            }

            packageService.DeletePackageByPackId(packId);

            return Ok(new { message = "Package deleted successfully." });
        }
    }
}
