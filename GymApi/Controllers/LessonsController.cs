using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using GymApi.Models;
using GymApi.Models.DTOs;

namespace GymApi.Controllers
{
    [Route("lessons")]
    [ApiController]
    public class LessonsController : ControllerBase
    {
        private readonly GymdbContext _context;

        public LessonsController(GymdbContext context)
        {
            _context = context;
        }

        [HttpPost("newLesson")]
        public async Task<IActionResult> NewLesson([FromBody] NewLessonDto newLessonDto)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(newLessonDto.Name) || string.IsNullOrWhiteSpace(newLessonDto.Trainer)
                    || newLessonDto.DurationMinutes <= 0 || newLessonDto.Level < 0)
                {
                    return StatusCode(400, new { message = "Hibás adatok", result = (object?)null });
                }

                var lesson = new Lesson
                {
                    Id = Guid.NewGuid(),
                    Name = newLessonDto.Name,
                    Trainer = newLessonDto.Trainer,
                    DurationMinutes = newLessonDto.DurationMinutes,
                    Level = newLessonDto.Level,
                    RegTime = DateTime.Now
                };

                await _context.Lessons.AddAsync(lesson);
                await _context.SaveChangesAsync();

                return StatusCode(201, new { message = "Felvéve", result = lesson });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpGet("allLesson")]
        public async Task<IActionResult> AllLesson()
        {
            try
            {
                var lessons = await _context.Lessons.ToListAsync();

                if (lessons.Count == 0)
                {
                    return StatusCode(404, new { message = "Nincs találat", result = lessons });
                }

                return StatusCode(200, new { message = "Lekérdezve", result = lessons });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpGet("byId")]
        public async Task<IActionResult> LessonById([FromQuery] Guid id)
        {
            try
            {
                var lesson = await _context.Lessons.SingleOrDefaultAsync(l => l.Id == id);

                if (lesson is null)
                {
                    return StatusCode(404, new { message = "Nincs találat", result = lesson });
                }

                return StatusCode(200, new { message = "Lekérdezve", result = lesson });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpPut("update")]
        public async Task<IActionResult> UpdateLesson([FromQuery] Guid id, [FromBody] UpdateLessonDto updateLessonDto)
        {
            try
            {
                var lesson = await _context.Lessons.FirstOrDefaultAsync(l => l.Id == id);

                if (lesson is null)
                {
                    return StatusCode(404, new { message = "Nincs találat", result = lesson });
                }

                if (string.IsNullOrWhiteSpace(updateLessonDto.Name) || string.IsNullOrWhiteSpace(updateLessonDto.Trainer)
                    || updateLessonDto.DurationMinutes <= 0 || updateLessonDto.Level < 0)
                {
                    return StatusCode(400, new { message = "Hibás adatok", result = (object?)null });
                }

                lesson.Name = updateLessonDto.Name;
                lesson.Trainer = updateLessonDto.Trainer;
                lesson.DurationMinutes = updateLessonDto.DurationMinutes;
                lesson.Level = updateLessonDto.Level;

                await _context.SaveChangesAsync();

                return StatusCode(200, new { message = "Frissítve", result = lesson });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpDelete("deleteLesson")]
        public async Task<IActionResult> DeleteLesson([FromQuery] Guid id)
        {
            try
            {
                var lesson = await _context.Lessons.FindAsync(id);

                if (lesson is null)
                {
                    return StatusCode(404, new { message = "Nincs találat", result = lesson });
                }

                _context.Lessons.Remove(lesson);
                await _context.SaveChangesAsync();

                return StatusCode(200, new { message = "Törölve", result = lesson.Name });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }
    }
}
