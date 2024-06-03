using Kinoro.Server.Model;
using Kinoro.Server.Service;
using Microsoft.AspNetCore.Mvc;

namespace Kinoro.Server.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CertificateController : ControllerBase
    {
        private readonly ICertificateService certificateService;

        public CertificateController(ICertificateService certificateService)
        {
            this.certificateService = certificateService;
        }

        [HttpGet("{orderId}")]
        public ActionResult<Certificates> GetCertificateByOrderId(string orderId)
        {
            var certificate = certificateService.GetCertByOrderId(orderId);

            if (certificate == null)
            {
                return NotFound($"Certificate with orderId = {orderId} not found");
            }

            return certificate;
        }
    }
}
