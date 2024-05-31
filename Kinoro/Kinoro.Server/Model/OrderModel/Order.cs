using Kinoro.Server.Model.PackageModel;
using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model.OrderModel
{
    [BsonIgnoreExtraElements]
    public class Order
    {
        [BsonId]
        [BsonElement("orderID")]
        public string OrderId { get; set; } = string.Empty;

        [BsonElement("packageDetails")]
        public List<PackageDetail> PackageDetails { get; set; } = new List<PackageDetail>();

        [BsonElement("orderStatus")]
        public string OrderStatus { get; set; } = string.Empty;

        [BsonElement("orderDesc")]
        public string OrderDesc { get; set; } = string.Empty;

        [BsonElement("quantity")]
        public int Quantity { get; set; }

        [BsonElement("totalPrice")]
        public double TotalPrice { get; set; }

        [BsonElement("totalTree")]
        public int TotalTree { get; set; }

        [BsonElement("orderDateCreated")]
        public string OrderDateCreated { get; set; } = string.Empty;

        [BsonElement("orderImg")]
        public string OrderImage { get; set; } = string.Empty;

        [BsonElement("orderCoords")]
        public Coordinate OrderCoords { get; set; } = new Coordinate();

        [BsonElement("customer")]
        public Customer Customer { get; set; } = new Customer();

        [BsonElement("teamID")]
        public string TeamId { get; set; } = string.Empty;

        [BsonElement("orderTracking")]
        public List<OrderTracking> OrderTracking { get; set; } = new List<OrderTracking>();
    }
}
