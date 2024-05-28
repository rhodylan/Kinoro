namespace Kinoro.Server.Service.AzureBlob
{
    public interface IBlobService
    {
        Task<string> UploadFileAsync(Stream fileStream, string fileName);
        Task<byte[]> DownloadFileAsync(string fileName);
    }
}
