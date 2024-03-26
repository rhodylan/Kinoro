namespace Kinoro.Server.Model.DatabaseSettings
{
    public class BillingCollectionSettings : MongoDatabaseSettings, IBillingCollectionSettings
    {
        public string BillingCollectionName { get; set; } = string.Empty;
    }
}
