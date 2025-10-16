using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        // GET: api/randomlynamed
        [HttpGet]
        public IActionResult Get()
        {
            var data = new { Message = "This is a randomly named controller", Timestamp = DateTime.UtcNow };
            return Ok(data);
        }

        // GET: api/randomlynamed/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var data = new { Id = id, Message = $"Item {id} from randomly named controller", Value = Guid.NewGuid() };
            return Ok(data);
        }

        // POST: api/randomlynamed
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("Creating a new item in randomly named controller");
            return Ok(new { Message = "Item created in randomly named controller", Data = value, Id = new Random().Next(1, 1000) });
        }

        // PUT: api/randomlynamed/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation($"Updating item with ID: {id} in randomly named controller");
            return Ok(new { Message = $"Item {id} updated in randomly named controller", Data = value });
        }

        // DELETE: api/randomlynamed/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting item with ID: {id} in randomly named controller");
            return Ok(new { Message = $"Item {id} deleted from randomly named controller" });
        }
    }
}