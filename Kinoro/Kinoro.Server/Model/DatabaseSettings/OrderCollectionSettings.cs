namespace Kinoro.Server.Model.DatabaseSettings
{
    public class OrderCollectionSettings : MongoDatabaseSettings, IOrderCollectionSettings
    {
        public string OrderCollectionName { get; set; } = string.Empty;
    }
}
