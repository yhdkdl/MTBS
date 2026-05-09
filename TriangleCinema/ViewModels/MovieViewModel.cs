using TriangleCinema.Models;
using Microsoft.AspNetCore.Mvc.Rendering;

namespace TriangleCinema.ViewModels
{
	public class MovieViewModel
	{
		public Movie Movie { get; set; }
		public IEnumerable<SelectListItem> Showtimes { get; set; }
		public int SelectedShowtime { get; set; }
		public DateTime SelectedShowdate { get; set; }
	}
}
