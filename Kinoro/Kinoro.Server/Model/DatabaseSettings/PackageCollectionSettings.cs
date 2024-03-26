namespace Kinoro.Server.Model.DatabaseSettings
{
    public class PackageCollectionSettings : MongoDatabaseSettings, IPackageCollectionSettings
    {
        public string PackageCollectionName { get; set; } = string.Empty;
    }
}
