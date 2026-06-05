using System.Globalization;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using TriangleCinema.Data;
using TriangleCinema.Models;

namespace TriangleCinema.Controllers
{
	[Authorize(Roles = "Admin")]
	public class AdminReservationManualController : Controller
	{
		private readonly TriangleCinemaDbContext _context;

		public AdminReservationManualController(TriangleCinemaDbContext context)
		{
			_context = context;
		}

		[HttpGet]
		public IActionResult Add()
		{
			PopulateMovieDropDown();
			return View();
		}

		private void PopulateMovieDropDown()
		{
			var movieItems = _context.Movies
					.AsNoTracking()
					.OrderByDescending(m => m.Id)
					.Select(m => new SelectListItem { Value = m.Id.ToString(), Text = m.Title })
					.ToList();
			ViewBag.Movies = movieItems;
		}


		[HttpPost]
		[ValidateAntiForgeryToken]
		public IActionResult Add(
			int? id,
			string firstName,
			string lastName,
			string? email,
			int movieId,
			DateTime date,
			int seats,
			decimal total,
			string actionName)
		{
			// Prevent HTTP 400 due to missing/invalid form fields: handle invalid inputs gracefully.
			if (!string.Equals(actionName, "Add", StringComparison.OrdinalIgnoreCase))
			{
				TempData["Error"] = "Invalid action.";
				return RedirectToAction("Add");
			}

			firstName ??= string.Empty;
			lastName ??= string.Empty;

			if (string.IsNullOrWhiteSpace(firstName) || string.IsNullOrWhiteSpace(lastName))
			{
				TempData["Error"] = "Customer name is required.";
				return RedirectToAction("Add");
			}


			if (seats <= 0)
			{
				TempData["Error"] = "Seats must be greater than 0.";
				return RedirectToAction("Add");
			}

			// Validate movie exists
			if (movieId <= 0)
			{
				TempData["Error"] = "Please select a movie.";
				return RedirectToAction("Add");
			}

			var movie = _context.Movies.FirstOrDefault(m => m.Id == movieId);
			if (movie == null)
			{
				TempData["Error"] = "Movie not found for the given ID.";
				return RedirectToAction("Reservations", "Admin");
			}



			// Find showdates for the selected movie on the requested date.
			// This fixes the issue where newly added movies could not be fetched correctly.
			var showdate = _context.Showdates
					.Include(sd => sd.Showtime)
					.FirstOrDefault(sd => sd.Date == date && sd.Showtime.MovieId == movieId);

			// Get a showtime for the selected movie (needed to determine the screen + seats)
			var showtime = _context.Showtimes
					.Where(st => st.MovieId == movieId)
					.OrderByDescending(st => st.Id)
					.FirstOrDefault();

			if (showtime == null)
			{
				TempData["Error"] = "No showtime found for selected movie.";
				return RedirectToAction("Reservations", "Admin");
			}

			if (showdate == null)
			{
				// If there is no showdate yet for this movie/date, create one using the latest showtime for the selected movie.
				showdate = new Showdate
				{
					Date = date,
					Reserved = 0,
					ShowtimeId = showtime.Id
				};
				_context.Showdates.Add(showdate);
				_context.SaveChanges();
			}


			// Choose seats from the screen (Seat rows are tied to a ScreenId through Seat.ScreenId)
			// If showtime has no screen, we cannot assign seats.
			if (showtime.ScreenId == null)
			{

				TempData["Error"] = "Selected showtime has no screen assigned.";
				return RedirectToAction("Reservations", "Admin");
			}

			int screenId = showtime.ScreenId.Value;

			var requestedSeats = _context.Seats
					.Where(s => s.ScreenId == screenId)
					.OrderBy(s => s.Row).ThenBy(s => s.Number)
					.ToList();

			if (!requestedSeats.Any())
			{
				TempData["Error"] = "No seats configured for this screen.";
				return RedirectToAction("Reservations", "Admin");
			}

			// Determine which seats are already taken for the given showdate (if it exists)
			IQueryable<int> takenSeatIdsQuery = _context.ReservationSeats
					.Include(rs => rs.Reservation)
					.Where(rs => showdate != null && rs.Reservation.ShowdateId == showdate.Id)
					.Select(rs => rs.SeatId);

			var takenSeatIds = showdate != null ? takenSeatIdsQuery.ToList() : new List<int>();

			var availableSeatIds = requestedSeats
					.Where(s => !takenSeatIds.Contains(s.Id))
					.Take(seats)
					.Select(s => s.Id)
					.ToList();

			if (availableSeatIds.Count != seats)
			{
				TempData["Error"] = $"Not enough available seats. Requested {seats}, available {availableSeatIds.Count}.";
				return RedirectToAction("Reservations", "Admin");
			}

			// If Total was not correct, keep admin-provided total as requested (no business logic changes)
			var reservation = new Reservation
			{
					Id = id.GetValueOrDefault(0),
					FirstName = firstName ?? string.Empty,
					LastName = lastName ?? string.Empty,
					Email = email,
					TotalPrice = total,
					ReservationSeats = new List<ReservationSeat>(),
			};

			// Use provided Id only if non-zero; Id is [Key] and typically identity.
			if (reservation.Id == 0)
			{
				reservation.Id = 0;
			}

			if (showdate == null)
			{
				showdate = new Showdate
				{
					Date = date,
					Reserved = 0,
					ShowtimeId = showtime.Id
				};
				_context.Showdates.Add(showdate);
				_context.SaveChanges();
			}

			reservation.ShowdateId = showdate.Id;
			reservation.Showdate = showdate;
			reservation.ReservationSeats = new List<ReservationSeat>();

			_context.Reservations.Add(reservation);
			_context.SaveChanges();

			foreach (var seatId in availableSeatIds)
			{
				_context.ReservationSeats.Add(new ReservationSeat
				{
					ReservationId = reservation.Id,
					SeatId = seatId
				});
			}

			showdate.Reserved += seats;
			_context.Showdates.Update(showdate);

			_context.SaveChanges();
			TempData["Success"] = "Reservation added successfully.";
			return RedirectToAction("Add");
		}
	}
}

