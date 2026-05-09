using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace TriangleCinema.Models
{
	public class ReservationSeat
	{
		[Key]
		public int Id { get; set; }
		
		[Required]
		public int ReservationId { get; set; }
		[ValidateNever]
		public virtual Reservation Reservation { get; set; }
		
		[Required]
		public int SeatId { get; set; }
		[ValidateNever]
		public virtual Seat Seat { get; set; }
	}
}
