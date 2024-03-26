namespace Kinoro.Server.Model.DatabaseSettings
{
    public class RefundCollectionSettings : MongoDatabaseSettings, IRefundCollectionSettings
    {
        public string RefundCollectionName { get; set; } = string.Empty;
    }
}
