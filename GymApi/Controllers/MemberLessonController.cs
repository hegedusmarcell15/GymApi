using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using GymApi.Models;
using GymApi.Models.DTOs;

namespace GymApi.Controllers
{
    [Route("memberlesson")]
    [ApiController]
    public class MemberLessonController : ControllerBase
    {
        private readonly GymdbContext _context;

        public MemberLessonController(GymdbContext context)
        {
            _context = context;
        }

        [HttpPost("assignLesson")]
        public async Task<IActionResult> AssignLesson([FromBody] NewMemberLessonDto newMemberLessonDto)
        {
            try
            {
                var member = await _context.Members.Include(m => m.Lessons)
                    .SingleOrDefaultAsync(m => m.Id == newMemberLessonDto.MemberId);

                var lesson = await _context.Lessons.FindAsync(newMemberLessonDto.LessonId);

                if (member is null || lesson is null)
                {
                    return StatusCode(404, new { message = "Hibás tag vagy óra Id", result = (object?)null });
                }

                bool isCreated = member.Lessons.Any(l => l.Id == newMemberLessonDto.LessonId);

                if (isCreated)
                {
                    return StatusCode(409, new { message = "Ez a tag már jelentkezett erre az órára", result = (object?)null });
                }

                member.Lessons.Add(lesson);
                await _context.SaveChangesAsync();

                return StatusCode(201, new { message = "Sikeres összerendelés", result = new { member.Id, MemberName = member.Name, LessonId = lesson.Id, LessonName = lesson.Name } });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpDelete("deleteLesson")]
        public async Task<IActionResult> DeleteLesson([FromBody] DeleteMemberLessonDto deleteMemberLessonDto)
        {
            try
            {
                var member = await _context.Members.Include(m => m.Lessons)
                    .FirstOrDefaultAsync(m => m.Id == deleteMemberLessonDto.MemberId);

                var lesson = await _context.Lessons.FindAsync(deleteMemberLessonDto.LessonId);

                if (member is null || lesson is null)
                {
                    return StatusCode(404, new { message = "Hibás tag vagy óra Id", result = (object?)null });
                }

                bool isCreated = member.Lessons.Any(l => l.Id == deleteMemberLessonDto.LessonId);

                if (!isCreated)
                {
                    return StatusCode(409, new { message = "Ez a tag nincs erre az órára jelentkezve", result = (object?)null });
                }

                member.Lessons.Remove(lesson);
                await _context.SaveChangesAsync();

                return StatusCode(200, new { message = "Sikeres törlés", result = (object?)null });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpGet("allMembersAllLessons")]
        public async Task<IActionResult> AllMembersAllLessons()
        {
            try
            {
                var members = await _context.Members
                    .Include(m => m.Lessons)
                    .Select(m => new
                    {
                        m.Id,
                        Member = m.Name,
                        MemberLessons = m.Lessons
                    })
                    .ToListAsync();

                return StatusCode(200, new { message = "Lekérdezve", result = members });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }

        [HttpGet("memberAndLessons")]
        public async Task<IActionResult> MemberAndLessons([FromQuery] Guid id)
        {
            try
            {
                var member = await _context.Members
                    .Where(m => m.Id == id)
                    .Select(m => new
                    {
                        m.Id,
                        m.Name,
                        MemberLessons = m.Lessons
                    })
                    .SingleOrDefaultAsync();

                if (member is null)
                {
                    return StatusCode(404, new { message = "Nincs ilyen tag", result = member });
                }

                return StatusCode(200, new { message = "Lekérdezve", result = member });
            }
            catch (Exception exception)
            {
                return StatusCode(400, new { message = "Hiba", result = exception.Message });
            }
        }
    }
}
