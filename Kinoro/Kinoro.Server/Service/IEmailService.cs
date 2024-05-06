namespace Kinoro.Server.Service
{
    public interface IEmailService
    {
        void EmailUser(string recipientEmail, string subject, string body);
    }
}
