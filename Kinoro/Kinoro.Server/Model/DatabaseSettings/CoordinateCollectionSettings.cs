namespace Kinoro.Server.Model.DatabaseSettings
{
    public class CoordinateCollectionSettings : MongoDatabaseSettings, ICoordinateCollectionSettings
    {
        public string CoordinateCollectionName { get; set; } = string.Empty;
    }
}
