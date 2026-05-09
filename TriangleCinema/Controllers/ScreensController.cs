using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using TriangleCinema.Data;
using TriangleCinema.Models;
using Microsoft.AspNetCore.Authorization;

namespace TriangleCinema.Controllers
{
    [Authorize(Roles = "Admin")]
    public class ScreensController : Controller
    {
        private readonly TriangleCinemaDbContext _context;

        public ScreensController(TriangleCinemaDbContext context)
        {
            _context = context;
        }

        public async Task<IActionResult> Index()
        {
              return _context.Screens != null ? 
                          View(await _context.Screens.ToListAsync()) :
                          Problem("Entity set 'Screens' is null.");
        }

        public async Task<IActionResult> Details(int? id)
        {
            if (id == null || _context.Screens == null) return NotFound();

            var screen = await _context.Screens
                .Include(s => s.Seats)
                .FirstOrDefaultAsync(m => m.Id == id);
                
            if (screen == null) return NotFound();

            return View(screen);
        }

        public IActionResult Create()
        {
            return View();
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> Create([Bind("Id,Name,TotalSeats")] Screen screen)
        {
            if (ModelState.IsValid)
            {
                _context.Add(screen);
                await _context.SaveChangesAsync();
                return RedirectToAction(nameof(Index));
            }
            return View(screen);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public async Task<IActionResult> GenerateSeats(int screenId, int rows, int columns)
        {
            var screen = await _context.Screens.Include(s => s.Seats).FirstOrDefaultAsync(s => s.Id == screenId);
            if (screen == null) return NotFound();

            if (screen.Seats.Any())
            {
                _context.Seats.RemoveRange(screen.Seats);
            }

            var alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
            for (int r = 0; r < rows; r++)
            {
                string rowName = r < alphabet.Length ? alphabet[r].ToString() : "Row" + r;
                for (int c = 1; c <= columns; c++)
                {
                    _context.Seats.Add(new Seat
                    {
                        ScreenId = screenId,
                        Row = rowName,
                        Number = c,
                        SeatType = r == 0 ? "VIP" : "Standard"
                    });
                }
            }
            
            screen.TotalSeats = rows * columns;
            _context.Update(screen);
            await _context.SaveChangesAsync();

            return RedirectToAction(nameof(Details), new { id = screenId });
        }
        
		public async Task<IActionResult> Delete(int? id)
		{
			if (id == null) return NotFound();
			var screen = await _context.Screens.FirstOrDefaultAsync(m => m.Id == id);
			if (screen == null) return NotFound();
			return View(screen);
		}

		[HttpPost, ActionName("Delete")]
		[ValidateAntiForgeryToken]
		public async Task<IActionResult> DeleteConfirmed(int id)
		{
			var screen = await _context.Screens.FindAsync(id);
			if (screen != null) _context.Screens.Remove(screen);
			await _context.SaveChangesAsync();
			return RedirectToAction(nameof(Index));
		}
    }
}
