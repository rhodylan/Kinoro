using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class CoordinateService : ICoordinateService
    {
        private readonly IMongoCollection<Coordinate> _coordinate;

        public CoordinateService(ICoordinateCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _coordinate = database.GetCollection<Coordinate>(settings.CoordinateCollectionName);
        }

        public List<Coordinate> GetAllCoordinates()
        {
            var listCoordinates = _coordinate.Find(coordinate => true).ToList();

            return listCoordinates;
        }

        public Coordinate GetCoordinateByCoordId(string coordId)
        {
            var getCoordinate = _coordinate.Find<Coordinate>(coordinate => coordinate.CoordId == coordId).FirstOrDefault();

            return getCoordinate;
        }
        
        public Coordinate AddCoordinate(Coordinate coordinate)
        {
            _coordinate.InsertOne(coordinate);

            return coordinate;
        }

        public void DeleteCoordinateByCoordId(string coordId)
        {
            _coordinate.DeleteOne(coordinate => coordinate.CoordId == coordId);
        }

        
    }
}
