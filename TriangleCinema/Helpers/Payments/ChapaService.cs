using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using Microsoft.Extensions.Options;

namespace TriangleCinema.Helpers.Payments
{
	public class ChapaService : IChapaService
	{
		private readonly HttpClient _httpClient;
		private readonly ChapaSettings _settings;
		private readonly ILogger<ChapaService> _logger;

		public ChapaService(HttpClient httpClient, IOptions<ChapaSettings> options, ILogger<ChapaService> logger)
		{
			_httpClient = httpClient;
			_settings = options.Value;
			_logger = logger;
			_httpClient.BaseAddress = new Uri(_settings.BaseUrl);
			_httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", _settings.SecretKey);
		}

		public async Task<ChapaInitializeResult> InitializePaymentAsync(ChapaInitializeRequest request, CancellationToken cancellationToken = default)
		{
			var payload = new
			{
				amount = request.Amount,
				currency = request.Currency,
				email = request.Email,
				first_name = request.FirstName,
				last_name = request.LastName,
				tx_ref = request.TxRef,
				callback_url = request.CallbackUrl,
				return_url = request.ReturnUrl,
				customization = new
				{
					title = request.Title,
					description = request.Description
				}
			};

			_logger.LogInformation("Initializing Chapa payment. TxRef: {TxRef}, Amount: {Amount}, Currency: {Currency}, Email: {Email}",
				request.TxRef,
				request.Amount,
				request.Currency,
				request.Email);

			using var httpContent = new StringContent(JsonSerializer.Serialize(payload), Encoding.UTF8, "application/json");
			using var response = await _httpClient.PostAsync("transaction/initialize", httpContent, cancellationToken);
			var content = await response.Content.ReadAsStringAsync(cancellationToken);
			var parsedMessage = TryExtractMessage(content);

			if (!response.IsSuccessStatusCode)
			{
				_logger.LogWarning("Chapa initialize failed with status {StatusCode}: {Response}", response.StatusCode, content);
				return new ChapaInitializeResult
				{
					Success = false,
					Message = string.IsNullOrWhiteSpace(parsedMessage)
						? $"Chapa initialize failed with HTTP {(int)response.StatusCode}."
						: parsedMessage,
					DebugDetails = content
				};
			}

			using var doc = JsonDocument.Parse(content);
			var root = doc.RootElement;
			var status = root.TryGetProperty("status", out var statusElement) ? statusElement.GetString() : string.Empty;
			var message = TryExtractMessage(content);
			var checkoutUrl = string.Empty;

			if (root.TryGetProperty("data", out var dataElement) && dataElement.TryGetProperty("checkout_url", out var checkoutUrlElement))
			{
				checkoutUrl = checkoutUrlElement.GetString() ?? string.Empty;
			}

			return new ChapaInitializeResult
			{
				Success = string.Equals(status, "success", StringComparison.OrdinalIgnoreCase) && !string.IsNullOrWhiteSpace(checkoutUrl),
				Message = message ?? string.Empty,
				CheckoutUrl = checkoutUrl,
				DebugDetails = content
			};
		}

		public async Task<ChapaVerifyResult> VerifyPaymentAsync(string txRef, CancellationToken cancellationToken = default)
		{
			_logger.LogInformation("Verifying Chapa payment. TxRef: {TxRef}", txRef);

			using var response = await _httpClient.GetAsync($"transaction/verify/{Uri.EscapeDataString(txRef)}", cancellationToken);
			var content = await response.Content.ReadAsStringAsync(cancellationToken);
			var parsedMessage = TryExtractMessage(content);

			if (!response.IsSuccessStatusCode)
			{
				_logger.LogWarning("Chapa verify failed with status {StatusCode}: {Response}", response.StatusCode, content);
				return new ChapaVerifyResult
				{
					Success = false,
					Message = string.IsNullOrWhiteSpace(parsedMessage)
						? $"Chapa verify failed with HTTP {(int)response.StatusCode}."
						: parsedMessage,
					DebugDetails = content
				};
			}

			using var doc = JsonDocument.Parse(content);
			var root = doc.RootElement;
			var responseStatus = root.TryGetProperty("status", out var statusElement) ? statusElement.GetString() : string.Empty;
			var message = TryExtractMessage(content);
			var paymentStatus = string.Empty;

			if (root.TryGetProperty("data", out var dataElement) && dataElement.TryGetProperty("status", out var paymentStatusElement))
			{
				paymentStatus = paymentStatusElement.GetString() ?? string.Empty;
			}

			var success = string.Equals(responseStatus, "success", StringComparison.OrdinalIgnoreCase)
				&& string.Equals(paymentStatus, "success", StringComparison.OrdinalIgnoreCase);

			return new ChapaVerifyResult
			{
				Success = success,
				Message = message ?? string.Empty,
				PaymentStatus = paymentStatus,
				DebugDetails = content
			};
		}

		private static string TryExtractMessage(string json)
		{
			if (string.IsNullOrWhiteSpace(json))
			{
				return string.Empty;
			}

			try
			{
				using var doc = JsonDocument.Parse(json);
				if (!doc.RootElement.TryGetProperty("message", out var messageElement))
				{
					return string.Empty;
				}

				if (messageElement.ValueKind == JsonValueKind.String)
				{
					return messageElement.GetString() ?? string.Empty;
				}

				if (messageElement.ValueKind == JsonValueKind.Object)
				{
					var details = new List<string>();
					foreach (var property in messageElement.EnumerateObject())
					{
						if (property.Value.ValueKind == JsonValueKind.Array)
						{
							var values = property.Value.EnumerateArray().Select(v => v.ToString());
							details.Add($"{property.Name}: {string.Join(", ", values)}");
						}
						else
						{
							details.Add($"{property.Name}: {property.Value}");
						}
					}

					return string.Join(" | ", details);
				}

				return messageElement.ToString();
			}
			catch
			{
				return string.Empty;
			}
		}
	}
}
