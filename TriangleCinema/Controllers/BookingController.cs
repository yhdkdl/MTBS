using System;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using TriangleCinema.Data;

namespace TriangleCinema.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class BookingController : ControllerBase
    {
        private readonly TriangleCinemaDbContext _context;

        public BookingController(TriangleCinemaDbContext context)
        {
            _context = context;
        }

        [HttpGet("GetSeatLayout")]
        public async Task<IActionResult> GetSeatLayout(int showtimeId, string showdateStr)
        {
            if (!DateTime.TryParse(showdateStr, out DateTime showdateObj)) 
                return BadRequest("Invalid date format");

            var showtime = await _context.Showtimes.Include(s => s.Screen).ThenInclude(sc => sc.Seats).FirstOrDefaultAsync(s => s.Id == showtimeId);
            if (showtime == null || showtime.Screen == null) return NotFound("Screen not found for this showtime");

            var showdate = await _context.Showdates
                .Include(sd => sd.Reservations)
                .ThenInclude(r => r.ReservationSeats)
                .FirstOrDefaultAsync(sd => sd.ShowtimeId == showtimeId && sd.Date == showdateObj);

            var reservedSeatIds = new System.Collections.Generic.HashSet<int>();
            if (showdate != null && showdate.Reservations != null)
            {
                foreach(var res in showdate.Reservations)
                {
                    if (res.ReservationSeats != null)
                    {
                        foreach(var rs in res.ReservationSeats)
                        {
                            reservedSeatIds.Add(rs.SeatId);
                        }
                    }
                }
            }

            var result = new {
                screenName = showtime.Screen.Name,
                totalSeats = showtime.Screen.TotalSeats,
                seats = showtime.Screen.Seats.GroupBy(s => s.Row).OrderBy(g => g.Key).Select(g => new {
                    row = g.Key,
                    items = g.OrderBy(s => s.Number).Select(s => new {
                        id = s.Id,
                        number = s.Number,
                        type = s.SeatType,
                        status = reservedSeatIds.Contains(s.Id) ? "Booked" : "Available",
                        price = s.SeatType == "VIP" ? 150 : 100 // Example pricing in Birr
                    })
                })
            };

            return Ok(result);
        }
    }
}
