using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class CustomerService : ICustomerService
    {
        private readonly IMongoCollection<Customer> _customers;

        public CustomerService(ICustomerCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _customers = database.GetCollection<Customer>(settings.CustomerCollectionName);
        }

        //public List<Customer> GetAllCustomersByOrgId(string orgId)
        //{
        //    return _customers.Find<Customer>(customer => customer.OrgId == orgId).ToList();
        //}       
        
        //public Customer GetCustomerByOrderId(string orderId)
        //{
        //    return _customers.Find<Customer>(customer => customer.OrderId == orderId).FirstOrDefault();
        //}

        public List<Customer> GetAllCustomers()
        {
            return _customers.Find<Customer>(customer => true).ToList();
        }

        public Customer GetCustomerByCustId(string custId)
        {
            return _customers.Find<Customer>(customer => customer.CustId == custId).FirstOrDefault();
        }

        public Customer AddCustomer(Customer customer)
        {
            _customers.InsertOne(customer);
            return customer;
        }

        public void DeleteCustomerByCustId(string custId)
        {
            _customers.DeleteOne(customer => customer.CustId == custId);
        }
    }
}
