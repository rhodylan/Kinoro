namespace Kinoro.Server.Model.DatabaseSettings
{
    public class PlantingTeamCollectionSettings : MongoDatabaseSettings, IPlantingTeamCollectionSettings
    {
        public string PlantingTeamCollectionName { get; set; } = string.Empty;
    }
}
