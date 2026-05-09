namespace TriangleCinema.Helpers.Payments
{
	public class ChapaSettings
	{
		public string SecretKey { get; set; } = string.Empty;
		public string BaseUrl { get; set; } = "https://api.chapa.co/v1/";
	}
}
