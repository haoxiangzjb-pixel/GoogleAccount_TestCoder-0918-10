using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var data = new { message = "Hello from Web API controller!", timestamp = DateTime.UtcNow };
            return Ok(data);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var data = new { id = id, name = $"Item {id}", description = "Sample item from API" };
            return Ok(data);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            if (value == null)
                return BadRequest("Request body cannot be empty");

            return CreatedAtAction(nameof(Get), new { id = 1 }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            if (id <= 0 || value == null)
                return BadRequest("Invalid parameters");

            return Ok(new { id = id, updated = true, data = value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            return Ok(new { id = id, deleted = true });
        }
    }
}