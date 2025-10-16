using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("Received POST request with value: {Value}", value);
            return Ok(new { message = "Received successfully", timestamp = DateTime.UtcNow });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation("Received PUT request for ID {Id} with value: {Value}", id, value);
            return Ok(new { message = $"Updated item {id} successfully", timestamp = DateTime.UtcNow });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            _logger.LogInformation("Received DELETE request for ID {Id}", id);
            return Ok(new { message = $"Deleted item {id} successfully", timestamp = DateTime.UtcNow });
        }
    }
}