using Kinoro.Server.Model;
using Kinoro.Server.Model.DatabaseSettings;
using Kinoro.Server.Model.PackageModel;
using MongoDB.Driver;

namespace Kinoro.Server.Service
{
    public class PackageService : IPackageService
    {
        private readonly IMongoCollection<Package> _packages;

        public PackageService(IPackageCollectionSettings settings, IMongoDatabaseSettings db, IMongoClient mongoClient)
        {
            var database = mongoClient.GetDatabase(db.DatabaseName);
            _packages = database.GetCollection<Package>(settings.PackageCollectionName);
        }

        public Package AddPackage(Package package)
        {
            _packages.InsertOne(package);

            return package;
        }

        public List<Package> GetAllPackages()
        {
            var listPackages = _packages.Find(package => true).ToList();

            return listPackages;
        }
        
        public List<Package> GetAllPackageByOrgID(string orgId)
        {
            var listPackages = _packages.Find(package => package.OrgId == orgId).ToList();

            return listPackages;
        }

        public Package GetPackageByPackId(string packId)
        {
            var getPackage = _packages.Find<Package>(package => package.PackId == packId).FirstOrDefault();

            return getPackage;
        }

        public void DeletePackageByPackId(string packId)
        {
            _packages.DeleteOne(package => package.PackId == packId);
        }

        public void DeletePackageByOrgId(string orgId){
            _packages.DeleteMany(package => package.OrgId == orgId);
        }

        public void UpdatePackageByPackId(string packId, Package packageIn)
        {
            var existingPackage = _packages.Find<Package>(package => package.PackId == packId).FirstOrDefault();

            if (existingPackage == null)
            {
                _packages.ReplaceOne(package => package.PackId == packId, packageIn);
            }

            //check if the input is the same as the existing
            if (existingPackage?.PackName != packageIn.PackName && packageIn.PackName != null)
            {
                var filter = Builders<Package>.Filter.Eq("_id", packId);
                var packNameUpdate = Builders<Package>.Update.Set("packName", packageIn.PackName);

                _packages.UpdateOne(filter, packNameUpdate);
            }

            if (existingPackage?.PackDesc != packageIn.PackDesc && packageIn.PackDesc != null)
            {
                var filter = Builders<Package>.Filter.Eq("_id", packId);
                var packDescUpdate = Builders<Package>.Update.Set("packDesc", packageIn.PackDesc);

                _packages.UpdateOne(filter, packDescUpdate);
            }

            if (existingPackage?.PackPrice != packageIn.PackPrice && packageIn.PackPrice != 0)
            {
                var filter = Builders<Package>.Filter.Eq("_id", packId);
                var packPriceUpdate = Builders<Package>.Update.Set("packPrice", packageIn.PackPrice);

                _packages.UpdateOne(filter, packPriceUpdate);
            }

            if (existingPackage?.NumOfTree != packageIn.NumOfTree && packageIn.NumOfTree != 0)
            {
                var filter = Builders<Package>.Filter.Eq("_id", packId);
                var numOfTreeUpdate = Builders<Package>.Update.Set("numOfTree", packageIn.NumOfTree);

                _packages.UpdateOne(filter, numOfTreeUpdate);
            }
        }
    }
}
