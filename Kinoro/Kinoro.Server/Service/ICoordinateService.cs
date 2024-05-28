using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface ICoordinateService
    {
        List<Coordinate> GetAllCoordinates();
        Coordinate GetCoordinateByCoordId(string orderId);
        Coordinate AddCoordinate(Coordinate coordinate);
        void DeleteCoordinateByCoordId(string orderId);
    }
}
