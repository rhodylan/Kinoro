using Kinoro.Server.Model.GeminiAI;
using Kinoro.Server.Service.GeminiAI;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Org.BouncyCastle.Asn1.Ocsp;

namespace Kinoro.Server.Controllers.GeminiAI
{
    [ApiController]
    [Route("api/[controller]")]
    public class GeminiAIController : ControllerBase
    {
        private readonly IGeminiAIService _geminiAIService;

        public GeminiAIController(IGeminiAIService geminiAIService)
        {
            _geminiAIService = geminiAIService;
        }

        [HttpPost]
        public async Task<IActionResult> QueryGemini([FromBody] Gemini request)
        {
            if (request == null || string.IsNullOrWhiteSpace(request.Message))
            {
                return BadRequest("Invalid request payload.");
            }

            var response = await _geminiAIService.GetGeminiResponse(request.Message);
            return Ok(response);
        }
    }
}
