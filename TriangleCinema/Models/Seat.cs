using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace TriangleCinema.Models
{
	public class Seat
	{
		[Key]
		public int Id { get; set; }
		
		[Required]
		public int ScreenId { get; set; }
		[ValidateNever]
		public virtual Screen Screen { get; set; }
		
		[Required]
		public string Row { get; set; }
		
		[Required]
		public int Number { get; set; }
		
		public string SeatType { get; set; } = "Standard"; // VIP, Standard
	}
}
