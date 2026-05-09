using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace TriangleCinema.Models
{
	public class Showtime
	{
		[Key]
		public int Id { get; set; }
		public string Time { get; set; }
		public bool IsDeleted { get; set; } = false;
		public int MovieId { get; set; }
		[ValidateNever]
		public virtual Movie Movie { get; set; }
		public int? ScreenId { get; set; }
		[ValidateNever]
		public virtual Screen Screen { get; set; }
		[ValidateNever]
		public virtual ICollection<Showdate> Showdates { get; set; }
	}
}
