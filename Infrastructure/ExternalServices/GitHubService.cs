using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Text.Json;

namespace SCI_Sales_Infrastructure.ExternalServices
{
    public class GitHubService
    {
        private readonly HttpClient _httpClient;

        public GitHubService(HttpClient httpClient)
        {
            _httpClient = httpClient;
        }

        public async Task<object?> GetUser(string username)
        {
            var response = await _httpClient.GetAsync($"users/{username}");

            if (!response.IsSuccessStatusCode)
                throw new Exception("GitHub API error");

            var json = await response.Content.ReadAsStringAsync();

            return JsonSerializer.Deserialize<object>(json);
        }
    }
}
