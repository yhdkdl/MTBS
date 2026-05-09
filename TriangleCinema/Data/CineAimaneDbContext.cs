using TriangleCinema.Models;
using Microsoft.AspNetCore.Identity.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore;

namespace TriangleCinema.Data
{
	public class TriangleCinemaDbContext : IdentityDbContext
	{
		public TriangleCinemaDbContext() { }
		public TriangleCinemaDbContext(DbContextOptions<TriangleCinemaDbContext> options) : base(options) { }
		public DbSet<Movie> Movies { get; set; }
		public DbSet<Showtime> Showtimes { get; set; }
		public DbSet<Showdate> Showdates { get; set; }
		public DbSet<Reservation> Reservations { get; set; }
		public DbSet<Screen> Screens { get; set; }
		public DbSet<Seat> Seats { get; set; }
		public DbSet<ReservationSeat> ReservationSeats { get; set; }
		protected override void OnModelCreating(ModelBuilder builder)
		{
			base.OnModelCreating(builder);
			builder.Seed();
		}
	}
}
