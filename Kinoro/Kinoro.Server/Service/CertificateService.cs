using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class CertificateService : ICertificateService
    {
        private readonly IMongoCollection<Certificates> _certificates;

        public CertificateService(ICertificatesCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _certificates = database.GetCollection<Certificates>(settings.CertificatesCollectionName);
        }

        public List<Certificates> GetAllCertificates()
        {
            var listCertificates = _certificates.Find(cert => true).ToList();

            return listCertificates;
        }

        public void GenerateCertificate(Certificates certificate)
        {
            _certificates.InsertOne(certificate);
        }

        public Certificates GetCertByCertId(string certId)
        {
            var getCert = _certificates.Find<Certificates>(cert => cert.CertId == certId).FirstOrDefault();

            return getCert;
        }

        public Certificates GetCertByOrderId(string orderId)
        {
            var getCert = _certificates.Find<Certificates>(cert => cert.OrderId == orderId).FirstOrDefault();

            return getCert;
        }
    }
}
