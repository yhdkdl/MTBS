using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.AspNetCore.Mvc.ModelBinding.Validation;

namespace TriangleCinema.Models
{
	public class Reservation
	{
		[Key]
		public int Id { get; set; }
		public string FirstName { get; set; }
		public string LastName { get; set; }
		public string? Email { get; set; }
		public int ShowdateId { get; set; }
		[ValidateNever]
		public virtual Showdate Showdate { get; set; }
		[Column(TypeName = "decimal(18,2)")]
		public decimal TotalPrice { get; set; }
		[ValidateNever]
		public virtual ICollection<ReservationSeat> ReservationSeats { get; set; }
	}
}
