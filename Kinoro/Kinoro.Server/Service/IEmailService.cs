namespace Kinoro.Server.Service
{
    public interface IEmailService
    {
        void EmailUser(string recipientEmail, string subject, string body);
        void EmailUserWithAttachment(string recipientEmail, string orderId, string subject, string body, IFormFile imageFile, IFormFile certificateFile);
    }
}
