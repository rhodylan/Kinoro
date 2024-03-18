using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IStudentService
    {
        List<Student> Get();
        Student Get(string id);
        Student Create(Student student);
        void Update(string id, Student studentIn);
        void Remove(string id);
    }
}
