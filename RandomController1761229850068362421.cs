using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomNumbers = new List<int>();
            var random = new Random();
            
            for (int i = 0; i < 5; i++)
            {
                randomNumbers.Add(random.Next(1, 100));
            }
            
            return Ok(randomNumbers);
        }

        // GET: api/random/single
        [HttpGet("single")]
        public IActionResult GetSingle()
        {
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            
            return Ok(new { value = randomNumber });
        }

        // POST: api/random/generate
        [HttpPost("generate")]
        public IActionResult GenerateRandom([FromBody] RandomRequest request)
        {
            if (request.Min >= request.Max)
            {
                return BadRequest("Min value must be less than Max value");
            }

            var random = new Random();
            var result = random.Next(request.Min, request.Max + 1);
            
            return Ok(new { value = result });
        }
    }

    public class RandomRequest
    {
        public int Min { get; set; } = 1;
        public int Max { get; set; } = 100;
    }
}