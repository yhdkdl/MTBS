namespace TriangleCinema.ViewModels
{
	public class TicketViewModel
	{
		public int TicketNumber { get; set; }
		public string FullName { get; set; }
		public string MovieTitle { get; set; }
		public DateTime Date { get; set; }
		public string Time { get; set; }
		public decimal TotalPrice { get; set; }
		public string SeatLabels { get; set; }
	}
}
