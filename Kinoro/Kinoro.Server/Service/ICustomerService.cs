using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface ICustomerService
    {
        List<Customer> GetAllCustomers();
        Customer GetCustomerByCustId(string custId);
        Customer AddCustomer(Customer customer);
        void DeleteCustomerByCustId(string custId);

    }
}
