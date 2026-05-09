using System.ComponentModel.DataAnnotations;

namespace TriangleCinema.ViewModels
{
	public class AdminForgotViewModel
	{
		[Required]
		[EmailAddress]
		public string Email { get; set; }
	}
}
