using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model
{
    [BsonIgnoreExtraElements]
    public class Billing
    {
        [BsonId]
        [BsonRepresentation(BsonType.ObjectId)]
        public string BillId { get; set; } = string.Empty;

        [BsonElement("custName")]
        public Order Order { get; set; } = new Order();

        [BsonElement("custList")]//array of customer details
        public Customer[] CustList { get; set; } = Array.Empty<Customer>();
    }
}
