namespace Kinoro.Server.Model.DatabaseSettings
{
    public class OrganizationCollectionSettings : MongoDatabaseSettings, IOrganizationCollectionSettings
    {
        public string OrganizationCollectionName { get; set; } = string.Empty;
    }
}
