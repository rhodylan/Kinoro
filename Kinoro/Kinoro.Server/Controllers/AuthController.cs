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
        public AuthController(IAuthService authService)
        {
            this.authService = authService;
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

        [HttpPost]
        public ActionResult<Auth> Post([FromBody] Auth auth)
        {
            authService.Create(auth);

            return CreatedAtRoute(nameof(GetAuthId), new { id = auth.UserId }, auth);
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
