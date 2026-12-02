namespace GymApi.Models.DTOs
{
    public class DeleteMemberLessonDto
    {
        public Guid MemberId { get; set; }

        public Guid LessonId { get; set; }
    }
}
