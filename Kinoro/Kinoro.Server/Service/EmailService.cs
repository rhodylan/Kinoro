using Kinoro.Server.Service.AzureBlob;
using MailKit.Net.Smtp;
using MimeKit;

namespace Kinoro.Server.Service
{
    public class EmailService : IEmailService
    {
        private readonly IBlobService blobService;

        public EmailService(IBlobService blobService)
        {
            this.blobService = blobService;
        }

        public void EmailUser(string recipientEmail, string subject, string body)
        {
            var message = new MimeMessage();
            message.From.Add(new MailboxAddress("Kinoro", "kinoro.edu@gmail.com"));
            message.To.Add(new MailboxAddress("", recipientEmail));
            message.Subject = subject;
            var bodyBuilder = new BodyBuilder
            {
                HtmlBody = body
            };
            message.Body = bodyBuilder.ToMessageBody();


            using (var client = new SmtpClient())
            {
                client.Connect("smtp.gmail.com", 587, false);
                client.Authenticate("kinoro.edu@gmail.com", "nfugipkqzlybpjcq");
                client.Send(message);
                client.Disconnect(true);
            }

        }

        public void EmailUserWithAttachment(string recipientEmail, string orderId, string subject, string body, IFormFile imageFile, IFormFile certificateFile)
        {
            var message = new MimeMessage();
            message.From.Add(new MailboxAddress("Kinoro", "kinoro.edu@gmail.com"));
            message.To.Add(new MailboxAddress("", recipientEmail));
            message.Subject = subject;

            // Create the multipart/mixed container to hold the message text and the attachment
            var bodyBuilder = new BodyBuilder();
            bodyBuilder.TextBody = body;

            // Image file path
            var fileExtension = Path.GetExtension(imageFile.FileName);

            // Attach the image file
            if (imageFile != null && imageFile.Length > 0)
            {
                using (var imageStream = imageFile.OpenReadStream())
                {
                    imageStream.Position = 0; // Reset stream position
                    bodyBuilder.Attachments.Add($"{orderId}-image{fileExtension}", imageStream, ContentType.Parse(imageFile.ContentType));
                }
            }

            // Attach the certificate file
            if (certificateFile != null && certificateFile.Length > 0)
            {
                using (var certStream = certificateFile.OpenReadStream())
                {
                    certStream.Position = 0; // Reset stream position
                    bodyBuilder.Attachments.Add($"{orderId}-cert.pdf", certStream, ContentType.Parse(certificateFile.ContentType));
                }
            }

            message.Body = bodyBuilder.ToMessageBody(); // Set the message body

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
