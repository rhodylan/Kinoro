namespace Kinoro.Server.Model.DatabaseSettings
{
    public class AddressCollectionSettings : MongoDatabaseSettings, IAddressCollectionSettings
    {
        public string AdressCollectionName { get; set; } = string.Empty;
    }
}
