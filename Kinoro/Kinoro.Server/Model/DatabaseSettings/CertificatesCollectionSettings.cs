namespace Kinoro.Server.Model.DatabaseSettings
{
    public class CertificatesCollectionSettings : MongoDatabaseSettings, ICertificatesCollectionSettings
    {
        public string CertificatesCollectionName { get; set; } = string.Empty;
    }
}
