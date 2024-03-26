namespace Kinoro.Server.Model.DatabaseSettings
{
    public class AuthCollectionSettings : MongoDatabaseSettings, IAuthCollectionSettings
    {
        public string AuthCollectionName { get; set; } = string.Empty;
    }
}
