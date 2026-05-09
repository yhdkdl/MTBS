using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace TriangleCinema.Models
{
	public class Screen
	{
		[Key]
		public int Id { get; set; }
		[Required]
		public string Name { get; set; }
		public int TotalSeats { get; set; }
		
		[ValidateNever]
		public virtual ICollection<Seat> Seats { get; set; }
		[ValidateNever]
		public virtual ICollection<Showtime> Showtimes { get; set; }
	}
}
