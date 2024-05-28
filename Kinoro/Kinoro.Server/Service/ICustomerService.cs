using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface ICustomerService
    {
        //List<Customer> GetAllCustomersByOrgId(string orgId);
        List<Customer> GetAllCustomers();
        Customer GetCustomerByCustId(string custId);
        //Customer GetCustomerByOrderId(string orderId);
        Customer AddCustomer(Customer customer);
        void DeleteCustomerByCustId(string custId);

    }
}
