namespace GymApi.Models.DTOs
{
    public class NewMemberLessonDto
    {
        public Guid MemberId { get; set; }

        public Guid LessonId { get; set; }
    }
}
