namespace Kinoro.Server.Model
{
    public interface IStudentStoreDatabaseSettings
    {
        string StudentsCollectionName { get; set; }
        string ConnectionString { get; set; }
        string DatabaseName { get; set; }

    }
}
