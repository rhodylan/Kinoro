using Kinoro.Server.Model;
using Kinoro.Server.Model.PackageModel;

namespace Kinoro.Server.Service
{
    public interface IPackageService
    {
        List<Package> GetAllPackages();
        List<Package> GetAllPackageByOrgID(string orgId);
        Package GetPackageByPackId(string packId);
        Package AddPackage(Package package);
        void UpdatePackageByPackId(string packId, Package packageIn);
        void DeletePackageByOrgId(string orgId);
        void DeletePackageByPackId(string packId);

    }
}
