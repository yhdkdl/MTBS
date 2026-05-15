using BarcodeLib;
using TriangleCinema.Data;
using TriangleCinema.Helpers.EmailSenderHelper;
using TriangleCinema.Helpers.Payments;
using TriangleCinema.Models;
using TriangleCinema.ViewModels;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.EntityFrameworkCore;
using System.Drawing;
using System.Globalization;
using System.Text.RegularExpressions;

namespace TriangleCinema.Controllers
{
	public class HomeController : Controller
	{
		private readonly TriangleCinemaDbContext _context;
		private readonly IChapaService _chapaService;
		private readonly ILogger<HomeController> _logger;
		private readonly IEmailService _emailService;
		private readonly IConfiguration _configuration;

		public HomeController(TriangleCinemaDbContext context, IChapaService chapaService, ILogger<HomeController> logger, IEmailService emailService, IConfiguration configuration)
		{
			_context = context;
			_chapaService = chapaService;
			_logger = logger;
			_emailService = emailService;
			_configuration = configuration;
		}
		public IActionResult Index()
		{
			var nowPlaying = _context.Movies.Where(m => m.StartDate <= DateTime.UtcNow && m.EndDate > DateTime.UtcNow).OrderByDescending(m => m.Id).ToList();
			var comingSoon = _context.Movies.Where(m => m.StartDate > DateTime.UtcNow).ToList();
			ViewBag.NowPlaying = nowPlaying;
			ViewBag.ComingSoon = comingSoon;
			return View();
		}
		public IActionResult Movies(string search)
		{
			if (string.IsNullOrEmpty(search))
			{
				return NotFound();
			}
			var movies = _context.Movies.Where(m => m.Title.Contains(search) && m.EndDate >= DateTime.Now).OrderByDescending(m => m.Id).ToList();
			ViewBag.Search = search;
			return View(movies);
		}
		public IActionResult Movie(int? id)
		{
			if (id == null || _context.Movies == null)
			{
				return NotFound();
			}
			var movie = _context.Movies.Include(m => m.Showtimes).FirstOrDefault(m => m.Id == id);
			if (movie == null || movie.EndDate < DateTime.Now)
			{
				return NotFound();
			}
			var showtimes = movie.Showtimes.Where(s => s.IsDeleted == false).Select(s => new SelectListItem { Value = s.Id.ToString(), Text = s.Time.ToString() });
			var movieViewModel = new MovieViewModel { Movie = movie, Showtimes = showtimes, SelectedShowdate = DateTime.Now, SelectedShowtime = 0 };
			return View(movieViewModel);
		}
		[HttpPost]
		[ValidateAntiForgeryToken]
		public IActionResult Checkout(MovieViewModel movieViewModel)
		{
			var selectedShowdate = movieViewModel.SelectedShowdate;
			var selectedShowtime = movieViewModel.SelectedShowtime;
			var selectedMovie = _context.Showtimes.Find(selectedShowtime)?.MovieId;
			var inDateTime = _context.Showdates.Where(s => s.Date == selectedShowdate && s.ShowtimeId == selectedShowtime);
			if (inDateTime.Any())
			{
				if (inDateTime.Select(a => a.Reserved).FirstOrDefault() == 100)
				{
					TempData["Info"] = "The screening time you chose is full.";
					return RedirectToAction(nameof(Movie), new { id = selectedMovie });
				}
			}
			ViewBag.MTitle = _context.Movies.Find(selectedMovie)?.Title.ToString();
			ViewBag.MPoster = _context.Movies.Find(selectedMovie)?.Poster.ToString();
			ViewBag.Showtime = _context.Showtimes.Find(selectedShowtime)?.Time.ToString();
			ViewBag.Showdate = selectedShowdate.ToString("MM/dd/yyyy");
			HttpContext.Session.SetInt32("ShowtimeId", selectedShowtime);
			HttpContext.Session.SetString("Showdate", selectedShowdate.ToString());
			ViewBag.ShowtimeId = selectedShowtime;
			return View();
		}
		[HttpPost]
		[ValidateAntiForgeryToken]
		public async Task<IActionResult> CheckoutPost(CheckoutViewModel checkoutViewModel)
		{
			if (!ModelState.IsValid)
			{
				var showtimeIdForModel = HttpContext.Session.GetInt32("ShowtimeId");
				var showdateStrForModel = HttpContext.Session.GetString("Showdate");
				if (showtimeIdForModel.HasValue && DateTime.TryParse(showdateStrForModel, out DateTime showdateForModel))
				{
					PopulateCheckoutViewBags(showtimeIdForModel.Value, showdateForModel);
				}
				return View("Checkout", checkoutViewModel);
			}

			var seatIds = checkoutViewModel.SelectedSeats
				.Split(',', StringSplitOptions.RemoveEmptyEntries)
				.Where(value => int.TryParse(value, out _))
				.Select(int.Parse)
				.Distinct()
				.ToList();

			if (!seatIds.Any())
			{
				ModelState.AddModelError(string.Empty, "Please select at least one seat.");
				var showtimeIdForModel = HttpContext.Session.GetInt32("ShowtimeId");
				var showdateStrForModel = HttpContext.Session.GetString("Showdate");
				if (showtimeIdForModel.HasValue && DateTime.TryParse(showdateStrForModel, out DateTime showdateForModel))
				{
					PopulateCheckoutViewBags(showtimeIdForModel.Value, showdateForModel);
				}
				return View("Checkout", checkoutViewModel);
			}

			var showtimeId = HttpContext.Session.GetInt32("ShowtimeId");
			var showdateStr = HttpContext.Session.GetString("Showdate");
			if (!showtimeId.HasValue || !DateTime.TryParse(showdateStr, out DateTime showdateValue))
			{
				return RedirectToAction(nameof(Index));
			}

			var existingShowdate = _context.Showdates.FirstOrDefault(s => s.Date == showdateValue && s.ShowtimeId == showtimeId.Value);
			if (existingShowdate != null)
			{
				bool anyTaken = _context.ReservationSeats.Any(rs => rs.Reservation.ShowdateId == existingShowdate.Id && seatIds.Contains(rs.SeatId));
				if (anyTaken)
				{
					ModelState.AddModelError(string.Empty, "Sorry! One or more of your selected seats were just taken. Please choose different seats.");
					PopulateCheckoutViewBags(showtimeId.Value, showdateValue);
					return View("Checkout", checkoutViewModel);
				}
			}

			HttpContext.Session.SetString("FirstName", checkoutViewModel.FirstName);
			HttpContext.Session.SetString("LastName", checkoutViewModel.LastName);
			HttpContext.Session.SetString("Email", checkoutViewModel.Email);
			HttpContext.Session.SetString("SelectedSeats", string.Join(',', seatIds));

			var selectedSeats = _context.Seats
				.Where(s => seatIds.Contains(s.Id))
				.Select(s => new { s.Id, s.SeatType })
				.ToList();

			if (selectedSeats.Count != seatIds.Count)
			{
				ModelState.AddModelError(string.Empty, "One or more selected seats are invalid. Please select again.");
				PopulateCheckoutViewBags(showtimeId.Value, showdateValue);
				return View("Checkout", checkoutViewModel);
			}

			decimal totalAmount = selectedSeats.Sum(s => string.Equals(s.SeatType, "VIP", StringComparison.OrdinalIgnoreCase) ? 150m : 100m);
			var amount = totalAmount.ToString("0.00", CultureInfo.InvariantCulture);
			var txRef = $"CA-{DateTime.UtcNow:yyyyMMddHHmmss}-{Guid.NewGuid():N}";
			HttpContext.Session.SetString("PaymentTxRef", txRef);

			var showtime = _context.Showtimes.FirstOrDefault(s => s.Id == showtimeId.Value);
			if (showtime == null)
			{
				return RedirectToAction(nameof(Index));
			}

			var movieTitle = _context.Movies.FirstOrDefault(m => m.Id == showtime.MovieId)?.Title ?? "Cinema Booking";
			var chapaTitle = ToChapaTitle(movieTitle);
			var chapaDescription = ToChapaDescription($"Seat reservation for {movieTitle}");
			var callbackUrl = Url.Action(nameof(ChapaCallback), "Home", null, Request.Scheme) ?? string.Empty;
			var returnUrl = Url.Action(nameof(ChapaCallback), "Home", null, Request.Scheme) ?? string.Empty;

			var initializeResult = await _chapaService.InitializePaymentAsync(new ChapaInitializeRequest
			{
				Amount = amount,
				Currency = "ETB",
				Email = checkoutViewModel.Email,
				FirstName = checkoutViewModel.FirstName,
				LastName = checkoutViewModel.LastName,
				TxRef = txRef,
				CallbackUrl = callbackUrl,
				ReturnUrl = returnUrl,
				Title = chapaTitle,
				Description = chapaDescription
			});

			if (!initializeResult.Success || string.IsNullOrWhiteSpace(initializeResult.CheckoutUrl))
			{
				_logger.LogWarning(
					"Chapa initialize did not return checkout URL. TxRef: {TxRef}. Message: {Message}. Details: {Details}",
					txRef,
					initializeResult.Message,
					initializeResult.DebugDetails);

				ModelState.AddModelError(
					string.Empty,
					$"Unable to start Chapa checkout: {initializeResult.Message}");
				PopulateCheckoutViewBags(showtimeId.Value, showdateValue);
				return View("Checkout", checkoutViewModel);
			}

			return Redirect(initializeResult.CheckoutUrl);
		}

		[HttpGet]
		public async Task<IActionResult> ChapaCallback(string? tx_ref, string? trx_ref, string? status)
		{
			var sessionTxRef = HttpContext.Session.GetString("PaymentTxRef");
			if (string.IsNullOrWhiteSpace(sessionTxRef))
			{
				return RedirectToMovieWithError("Payment session expired or invalid. Please book again.");
			}

			if (!string.IsNullOrWhiteSpace(tx_ref) && !string.Equals(sessionTxRef, tx_ref, StringComparison.OrdinalIgnoreCase))
			{
				_logger.LogWarning(
					"Chapa callback tx_ref mismatch. SessionTxRef: {SessionTxRef}, QueryTxRef: {QueryTxRef}, TrxRef: {TrxRef}",
					sessionTxRef,
					tx_ref,
					trx_ref);

				return RedirectToMovieWithError("Payment callback reference mismatch.");
			}

			_logger.LogInformation(
				"Received Chapa callback. SessionTxRef: {SessionTxRef}, QueryTxRef: {QueryTxRef}, TrxRef: {TrxRef}, Status: {Status}",
				sessionTxRef,
				tx_ref,
				trx_ref,
				status);

			if (!string.IsNullOrWhiteSpace(status) && !string.Equals(status, "success", StringComparison.OrdinalIgnoreCase))
			{
				return RedirectToMovieWithError("Payment was cancelled or failed.");
			}

			var verifyResult = await _chapaService.VerifyPaymentAsync(sessionTxRef);
			if (!verifyResult.Success)
			{
				_logger.LogWarning(
					"Chapa verification failed. TxRef: {TxRef}. Message: {Message}. Details: {Details}",
					sessionTxRef,
					verifyResult.Message,
					verifyResult.DebugDetails);

				return RedirectToMovieWithError($"Payment verification failed: {verifyResult.Message}");
			}

			var finalizeResult = FinalizeReservationFromSession();
			if (!finalizeResult.Success || finalizeResult.Ticket == null)
			{
				return RedirectToMovieWithError(finalizeResult.ErrorMessage ?? "Booking failed after payment verification.");
			}

			HttpContext.Session.Clear();
			return View("Ticket", finalizeResult.Ticket);
		}

		[HttpGet]
		public IActionResult Ticket(int id)
		{
			var reservation = _context.Reservations
				.Include(r => r.Showdate)
				.ThenInclude(sd => sd.Showtime)
				.ThenInclude(st => st.Movie)
				.Include(r => r.ReservationSeats)
				.ThenInclude(rs => rs.Seat)
				.FirstOrDefault(r => r.Id == id);

			if (reservation == null)
			{
				return NotFound();
			}

			var seatLabels = reservation.ReservationSeats
				.Select(rs => $"{rs.Seat.Row}{rs.Seat.Number}")
				.OrderBy(label => label)
				.ToList();

			var ticketViewModel = new TicketViewModel
			{
				TicketNumber = reservation.Id,
				FullName = $"{reservation.FirstName} {reservation.LastName}",
				MovieTitle = reservation.Showdate.Showtime.Movie.Title,
				Date = reservation.Showdate.Date,
				Time = reservation.Showdate.Showtime.Time,
				TotalPrice = reservation.TotalPrice,
				SeatLabels = seatLabels.Any() ? string.Join(", ", seatLabels) : "N/A"
			};

			return View(ticketViewModel);
		}

		private void PopulateCheckoutViewBags(int showtimeId, DateTime showdate)
		{
			var showtime = _context.Showtimes.FirstOrDefault(s => s.Id == showtimeId);
			if (showtime == null)
			{
				return;
			}

			var movie = _context.Movies.FirstOrDefault(m => m.Id == showtime.MovieId);
			ViewBag.MTitle = movie?.Title;
			ViewBag.MPoster = movie?.Poster;
			ViewBag.Showtime = showtime.Time;
			ViewBag.Showdate = showdate.ToString("MM/dd/yyyy");
			ViewBag.ShowtimeId = showtimeId;
		}

		private IActionResult RedirectToMovieWithError(string message)
		{
			TempData["Info"] = message;
			var showtimeId = HttpContext.Session.GetInt32("ShowtimeId");
			if (showtimeId.HasValue)
			{
				var movieId = _context.Showtimes.FirstOrDefault(s => s.Id == showtimeId.Value)?.MovieId;
				if (movieId.HasValue)
				{
					return RedirectToAction(nameof(Movie), new { id = movieId.Value });
				}
			}

			return RedirectToAction(nameof(Index));
		}

		private (bool Success, string? ErrorMessage, TicketViewModel? Ticket) FinalizeReservationFromSession()
		{
			using var transaction = _context.Database.BeginTransaction();
			try
			{
				var showtimeId = HttpContext.Session.GetInt32("ShowtimeId");
				var showdateValue = HttpContext.Session.GetString("Showdate");
				var firstName = HttpContext.Session.GetString("FirstName");
				var lastName = HttpContext.Session.GetString("LastName");
				var email = HttpContext.Session.GetString("Email");
				var selectedSeatsStr = HttpContext.Session.GetString("SelectedSeats");

				if (!showtimeId.HasValue || string.IsNullOrWhiteSpace(showdateValue) || !DateTime.TryParse(showdateValue, out DateTime showdateDate))
				{
					return (false, "Missing booking details in session.", null);
				}

				var seatIds = selectedSeatsStr?
					.Split(',', StringSplitOptions.RemoveEmptyEntries)
					.Where(value => int.TryParse(value, out _))
					.Select(int.Parse)
					.Distinct()
					.ToList() ?? new List<int>();

				if (!seatIds.Any())
				{
					return (false, "No seats were selected for this booking.", null);
				}

				var selectedSeatRecords = _context.Seats
					.Where(s => seatIds.Contains(s.Id))
					.Select(s => new { s.Id, s.Row, s.Number, s.SeatType })
					.ToList();

				if (selectedSeatRecords.Count != seatIds.Count)
				{
					return (false, "One or more selected seats are invalid.", null);
				}

				decimal totalPrice = selectedSeatRecords.Sum(s => string.Equals(s.SeatType, "VIP", StringComparison.OrdinalIgnoreCase) ? 150m : 100m);

				var showtime = _context.Showtimes.Include(s => s.Movie).FirstOrDefault(s => s.Id == showtimeId.Value);
				if (showtime == null)
				{
					return (false, "Selected showtime is no longer available.", null);
				}

				var showdate = _context.Showdates.FirstOrDefault(s => s.Date == showdateDate && s.ShowtimeId == showtimeId.Value);
				if (showdate != null)
				{
					bool criticalConflict = _context.ReservationSeats.Any(rs => rs.Reservation.ShowdateId == showdate.Id && seatIds.Contains(rs.SeatId));
					if (criticalConflict)
					{
						transaction.Rollback();
						return (false, "One or more seats were booked by someone else during payment. Please choose new seats.", null);
					}

					showdate.Reserved += seatIds.Count;
					_context.Showdates.Update(showdate);
				}
				else
				{
					showdate = new Showdate
					{
						Date = showdateDate,
						Reserved = seatIds.Count,
						ShowtimeId = showtimeId.Value,
					};
					_context.Showdates.Add(showdate);
				}

				var reservation = new Reservation
				{
					FirstName = firstName ?? string.Empty,
					LastName = lastName ?? string.Empty,
					Email = email,
					Showdate = showdate,
					TotalPrice = totalPrice
				};
				_context.Reservations.Add(reservation);

				foreach (var seatId in seatIds)
				{
					_context.ReservationSeats.Add(new ReservationSeat
					{
						Reservation = reservation,
						SeatId = seatId
					});
				}

				_context.SaveChanges();
				transaction.Commit();

				var bookedSeatLabels = selectedSeatRecords
					.Select(s => $"{s.Row}{s.Number}")
					.OrderBy(label => label)
					.ToList();

				return (true, null, new TicketViewModel
				{
					TicketNumber = reservation.Id,
					FullName = $"{reservation.FirstName} {reservation.LastName}",
					MovieTitle = showtime.Movie.Title,
					Date = showdateDate,
					Time = showtime.Time,
					TotalPrice = reservation.TotalPrice,
					SeatLabels = bookedSeatLabels.Any() ? string.Join(", ", bookedSeatLabels) : "N/A"
				});
			}
			catch (Exception ex)
			{
				transaction.Rollback();
				_logger.LogError(ex, "Booking finalization failed after Chapa verification.");
				return (false, "Booking failed after payment verification. Please contact support.", null);
			}
		}
		[HttpPost]
		[ValidateAntiForgeryToken]
		public async Task<IActionResult> Contact(ContactViewModel model)
		{
			if (!ModelState.IsValid)
			{
				var errors = string.Join(" ", ModelState.Values.SelectMany(v => v.Errors).Select(e => e.ErrorMessage));
				TempData["ContactError"] = string.IsNullOrEmpty(errors) ? "Please fill in all fields correctly." : errors;
				return RedirectToAction(nameof(Index), "Home", null, "contact");
			}

			var recipientEmail = _configuration["ContactEmail"];
			if (string.IsNullOrWhiteSpace(recipientEmail))
			{
				_logger.LogWarning("ContactEmail is not configured in appsettings.json.");
				TempData["ContactError"] = "Contact service is not configured on the server.";
				return RedirectToAction(nameof(Index), "Home", null, "contact");
			}

			try
			{
				var emailBody =
					"<div style=\"font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; border: 1px solid #e0e0e0; border-radius: 8px; overflow: hidden;\">" +
					"  <div style=\"background-color: #1a1a2e; padding: 24px 32px;\">" +
					"    <h2 style=\"color: #ffffff; margin: 0; font-size: 20px;\">&#127916; New Contact Message &mdash; Triangle Cinema</h2>" +
					"  </div>" +
					"  <div style=\"padding: 28px 32px; background-color: #ffffff;\">" +
					"    <table style=\"width: 100%; border-collapse: collapse;\">" +
					"      <tr>" +
					"        <td style=\"padding: 8px 0; color: #666; font-size: 13px; width: 80px;\">FROM</td>" +
					$"        <td style=\"padding: 8px 0; font-weight: 600; color: #1a1a2e;\">{model.Name}</td>" +
					"      </tr>" +
					"      <tr>" +
					"        <td style=\"padding: 8px 0; color: #666; font-size: 13px;\">EMAIL</td>" +
					$"        <td style=\"padding: 8px 0; color: #1a1a2e;\"><a href=\"mailto:{model.Email}\" style=\"color: #0066cc;\">{model.Email}</a></td>" +
					"      </tr>" +
					"    </table>" +
					"    <hr style=\"border: none; border-top: 1px solid #e0e0e0; margin: 20px 0;\">" +
					"    <h4 style=\"color: #333; margin: 0 0 10px;\">Message</h4>" +
					$"    <p style=\"color: #444; line-height: 1.7; white-space: pre-wrap; margin: 0;\">{System.Net.WebUtility.HtmlEncode(model.Message)}</p>" +
					"  </div>" +
					"  <div style=\"background-color: #f5f5f5; padding: 16px 32px; font-size: 12px; color: #999; text-align: center;\">" +
					"    This message was sent via the Triangle Cinema contact form." +
					"  </div>" +
					"</div>";

				await _emailService.Send(new EmailModel
				{
					To = new List<string> { recipientEmail },
					Subject = $"Contact Us: Message from {model.Name}",
					Content = emailBody
				});

				TempData["ContactSuccess"] = "Your message has been sent successfully!";
			}
			catch (Exception ex)
			{
				_logger.LogError(ex, "SMTP Error sending contact email: {Message}", ex.Message);
				TempData["ContactError"] = "Email delivery failed: " + (ex.InnerException?.Message ?? ex.Message);
			}

			return RedirectToAction(nameof(Index), "Home", null, "contact");
		}

		public IActionResult GenerateBarcode(string toEncode)
		{
			Barcode barcode = new();
			Image image = barcode.Encode(TYPE.CODE39Extended, toEncode, Color.Black, Color.White, 2500, 1000);
			return File(ConvertImageToByte(image), "image/jpeg");
		}
		private static byte[] ConvertImageToByte(Image image)
		{
			using MemoryStream memoryStream = new();
			image.Save(memoryStream, System.Drawing.Imaging.ImageFormat.Png);
			return memoryStream.ToArray();
		}

		private static string ToChapaTitle(string text)
		{
			return ToChapaSafeText(text, maxLength: 16, fallback: "TriangleCinema");
		}

		private static string ToChapaDescription(string text)
		{
			return ToChapaSafeText(text, maxLength: 80, fallback: "Seat reservation");
		}

		private static string ToChapaSafeText(string text, int maxLength, string fallback)
		{
			var candidate = string.IsNullOrWhiteSpace(text) ? fallback : text;
			candidate = Regex.Replace(candidate, @"[^A-Za-z0-9\-_. ]", " ");
			candidate = Regex.Replace(candidate, @"\s+", " ").Trim();

			if (string.IsNullOrWhiteSpace(candidate))
			{
				candidate = fallback;
			}

			if (candidate.Length > maxLength)
			{
				candidate = candidate[..maxLength].Trim();
			}

			return candidate;
		}
	}
}