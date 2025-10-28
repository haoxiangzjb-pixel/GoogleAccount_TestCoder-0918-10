using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        [HttpGet]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id >= 0 && id < Summaries.Length)
            {
                return Ok(Summaries[id]);
            }
            
            return NotFound();
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }
            
            // In a real application, you would add the value to a database
            return Ok(new { message = "Value received successfully", value = value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }
            
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }
            
            // In a real application, you would update the record in a database
            return Ok(new { message = $"Item {id} updated successfully", value = value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }
            
            // In a real application, you would delete the record from a database
            return Ok(new { message = $"Item {id} deleted successfully" });
        }
    }
}