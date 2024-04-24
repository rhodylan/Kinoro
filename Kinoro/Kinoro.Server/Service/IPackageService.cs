using Kinoro.Server.Model;

namespace Kinoro.Server.Service
{
    public interface IPackageService
    {
        List<Package> GetAllPackageByOrgID(string orgId);
        Package GetPackageByPackId(string packId);
        Package AddPackage(Package package);
        void UpdatePackageByPackId(string packId, Package packageIn);
        void DeletePackageByPackId(string packId);

    }
}
