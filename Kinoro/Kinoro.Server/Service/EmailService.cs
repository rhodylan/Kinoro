using MailKit.Net.Smtp;
using MimeKit;

namespace Kinoro.Server.Service
{
    public class EmailService : IEmailService
    {
        public void EmailUser(string recipientEmail, string subject, string body)
        {
            var message = new MimeMessage();
            message.From.Add(new MailboxAddress("Kinoro", "kinoro.edu@gmail.com"));
            message.To.Add(new MailboxAddress("", recipientEmail));
            message.Subject = subject;
            message.Body = new TextPart("plain")
            {
                Text = body
            };

            using (var client = new SmtpClient())
            {
                client.Connect("smtp.gmail.com", 587, false);
                client.Authenticate("kinoro.edu@gmail.com", "nfugipkqzlybpjcq");
                client.Send(message);
                client.Disconnect(true);
            }

        }
    }
}
