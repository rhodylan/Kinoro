using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface ICertificateService
    {
        public List<Certificates> GetAllCertificates();
        public Certificates GetCertByOrderId(string orderId);
        public Certificates GetCertByCertId(string certId);
        public void GenerateCertificate(Certificates certificates);
    }
}
