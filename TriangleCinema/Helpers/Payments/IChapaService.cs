namespace TriangleCinema.Helpers.Payments
{
	public interface IChapaService
	{
		Task<ChapaInitializeResult> InitializePaymentAsync(ChapaInitializeRequest request, CancellationToken cancellationToken = default);
		Task<ChapaVerifyResult> VerifyPaymentAsync(string txRef, CancellationToken cancellationToken = default);
	}

	public class ChapaInitializeRequest
	{
		public string Amount { get; set; } = "0";
		public string Currency { get; set; } = "ETB";
		public string Email { get; set; } = string.Empty;
		public string FirstName { get; set; } = string.Empty;
		public string LastName { get; set; } = string.Empty;
		public string TxRef { get; set; } = string.Empty;
		public string CallbackUrl { get; set; } = string.Empty;
		public string ReturnUrl { get; set; } = string.Empty;
		public string Title { get; set; } = "TriangleCinema Ticket Booking";
		public string Description { get; set; } = "Cinema seat reservation";
	}

	public class ChapaInitializeResult
	{
		public bool Success { get; set; }
		public string Message { get; set; } = string.Empty;
		public string CheckoutUrl { get; set; } = string.Empty;
		public string DebugDetails { get; set; } = string.Empty;
	}

	public class ChapaVerifyResult
	{
		public bool Success { get; set; }
		public string Message { get; set; } = string.Empty;
		public string PaymentStatus { get; set; } = string.Empty;
		public string DebugDetails { get; set; } = string.Empty;
	}
}
