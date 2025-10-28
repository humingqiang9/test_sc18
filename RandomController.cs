using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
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
        public ActionResult<IEnumerable<string>> Get()
        {
            var random = new Random();
            var sampleData = new string[5];
            for (int i = 0; i < sampleData.Length; i++)
            {
                sampleData[i] = Summaries[random.Next(Summaries.Length)];
            }
            
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }
            
            return Ok(Summaries[id]);
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            // Example POST method
            return Ok($"Received: {value}");
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            // Example PUT method
            return Ok($"Updated item {id} with value: {value}");
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Example DELETE method
            return Ok($"Deleted item {id}");
        }
    }
}