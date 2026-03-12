using Microsoft.AspNetCore.Mvc;
using SCI_Sales_Infrastructure.ExternalServices;

namespace SCI_Sales_API.Controllers
{
    [ApiController]
    [Route("api/github")]
    public class GitHubController : ControllerBase
    {
        private readonly GitHubService _service;

        public GitHubController(GitHubService service)
        {
            _service = service;
        }

        [HttpGet("{username}")]
        public async Task<IActionResult> GetUser(string username)
        {
            var result = await _service.GetUser(username);
            return Ok(result);
        }
    }
}
