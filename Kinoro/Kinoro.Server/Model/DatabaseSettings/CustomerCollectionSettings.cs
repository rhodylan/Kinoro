namespace Kinoro.Server.Model.DatabaseSettings
{
    public class CustomerCollectionSettings : MongoDatabaseSettings, ICustomerCollectionSettings
    {
        public string CustomerCollectionName { get; set; } = string.Empty;
    }
}
