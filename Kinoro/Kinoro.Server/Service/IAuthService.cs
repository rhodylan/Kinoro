using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IAuthService
    {
        List<Auth> Get(); //list of all users
        Auth Get(string id); //get user by id
        Auth GetByEmail(string email); //get user by email
        Auth Create(Auth auth); //create a new user
        void EmailUser(string recipientEmail); //send email to user (for recovery)
        void Update(string id, Auth authIn); //update user by id
        void Remove(string id); //remove user by id

    }
}
