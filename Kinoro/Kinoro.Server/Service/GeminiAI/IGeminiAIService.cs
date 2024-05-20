namespace Kinoro.Server.Service.GeminiAI
{
    public interface IGeminiAIService
    {
        Task<string> GetGeminiResponse(string input);
    }
}
