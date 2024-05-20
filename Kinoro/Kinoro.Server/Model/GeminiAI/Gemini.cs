namespace Kinoro.Server.Model.GeminiAI
{
    public class Gemini
    {
        public List<string> History { get; set; } = new List<string>();
        public string Message { get; set; } = string.Empty;
    }
}
