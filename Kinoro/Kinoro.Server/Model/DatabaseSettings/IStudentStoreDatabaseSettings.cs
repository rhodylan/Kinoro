namespace Kinoro.Server.Model.DatabaseSettings
{
    public interface IStudentStoreDatabaseSettings
    {
        string StudentsCollectionName { get; set; }
        string ConnectionString { get; set; }
        string DatabaseName { get; set; }

    }
}
