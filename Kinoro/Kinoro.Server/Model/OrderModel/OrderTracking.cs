using MongoDB.Bson.Serialization.Attributes;

namespace Kinoro.Server.Model.OrderModel
{
    [BsonIgnoreExtraElements]
    public class OrderTracking
    {
        [BsonElement("trackDescription")]
        public string TrackDescription { get; set; } = string.Empty;

        [BsonElement("trackDate")]
        public string TrackDate { get; set; } = string.Empty;
    }
}
