namespace TriangleCinema.Helpers.EmailSenderHelper
{
	public interface IEmailService
	{
		Task Send(EmailModel message);
	}
}