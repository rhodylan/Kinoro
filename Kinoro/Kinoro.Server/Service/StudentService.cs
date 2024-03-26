using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class StudentService : IStudentService
    {
        private readonly IMongoCollection<Student> _students;

        public StudentService(IStudentStoreDatabaseSettings settings, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(settings.DatabaseName);
            _students = database.GetCollection<Student>(settings.StudentsCollectionName);
        }

        public Student Create(Student student)
        {
            _students.InsertOne(student);

            return student;
        }

        public List<Student> Get()
        {
            var listStudents = _students.Find(student => true).ToList();

            return listStudents;
        }

        public Student Get(string id)
        {
            var getStudent = _students.Find<Student>(student => student.StudentId == id).FirstOrDefault();

            return getStudent;
        }

        public void Remove(string id)
        {
            _students.DeleteOne(student => student.StudentId == id);
        }

        public void Update(string id, Student studentIn)
        {
            _students.ReplaceOne(student => student.StudentId == id, studentIn);
        }
    }
}
