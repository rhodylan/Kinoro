namespace Kinoro.Server.Model.DatabaseSettings
{
    public class PlantingMemberCollectionSettings : MongoDatabaseSettings, IPlantingMemberCollectionSettings
    {
        public string PlantingMemberCollectionName { get; set; } = string.Empty;
    }
}
