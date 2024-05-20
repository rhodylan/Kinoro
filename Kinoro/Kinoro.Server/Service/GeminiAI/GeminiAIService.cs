using ChatAIze.GenerativeCS.Clients;
using Kinoro.Server.Model.GeminiAI;
using Microsoft.Extensions.Options;

namespace Kinoro.Server.Service.GeminiAI
{
    public class GeminiAIService : IGeminiAIService
    {
        //private readonly HttpClient _httpClient;
        //private readonly GeminiAiApiSettings _geminiAiApiSettings;
        private readonly GeminiClient _geminiClient;

        public GeminiAIService(GeminiClient geminiClient)
        {
            //_httpClient = httpClient;
            //_geminiAiApiSettings = geminiAiApiSettings.Value;
            _geminiClient = geminiClient;
        }

        public async Task<string> GetGeminiResponse(string input)
        {
            var completionResponse = await _geminiClient.CompleteAsync(input);

            //convert to string

            return completionResponse.ToString();
        }


    }
}
