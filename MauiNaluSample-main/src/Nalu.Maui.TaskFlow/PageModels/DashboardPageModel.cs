using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using System.Text.Json;
using System.Text.Json.Serialization;
using TimeTracker.Models;
using TimeTracker.Services;

namespace TimeTracker.PageModels;

public partial class DashboardPageModel(INavigationService navigationService, TaskService taskService)
    : ObservableObject, IAppearingAware
{
    private const int DueSoonDays = 27;

    [ObservableProperty]
    private int _totalTasks;


    [ObservableProperty]
    private int _completedTasks;

    [ObservableProperty]
    private int _overdueTasks;

    [ObservableProperty]
    private int _highPriorityTasks;

    [ObservableProperty]
    private double _completionRatio;





    public async ValueTask OnAppearingAsync()
    {
        try
        {
            await taskService.EnsureInitializedAsync();

            TotalTasks = taskService.TotalTasks;
            CompletedTasks = taskService.CompletedTasks;
            OverdueTasks = taskService.OverdueTasks;
            HighPriorityTasks = taskService.HighPriorityTasks;
            DueSoonTasks = taskService.GetAllTasks().Count(t => !t.IsCompleted && t.DueDate >= DateTime.Today && t.DueDate <= DateTime.Today.AddDays(DueSoonDays));
             RefreshDashboardExtras();
            CompletionRatio = TotalTasks <= 0 ? 0 : CompletedTasks / (double)TotalTasks;

            // Force donut chart to repaint immediately (in case initial bind happens before ratios are set)
            _ = RefreshAsync();

        }
        catch (Exception)
        {
            // Prevent crash loops on startup.
            TotalTasks = 0;
            CompletedTasks = 0;
            OverdueTasks = 0;
            HighPriorityTasks = 0;
            CompletionRatio = 0;

            LastUpdatedText = "Failed to load";
        }
    }









    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToAllTasksAsync()
        => navigationService.GoToAsync(
            Navigation.Relative().Push<TaskListPageModel>());

    //[RelayCommand(AllowConcurrentExecutions = false)]
    //private Task GoToOverdueAsync()
    //    => navigationService.GoToAsync(
    //        Navigation.Relative().Push<TaskListPageModel>()
    //            .WithIntent(new TaskListFilter { OverdueOnly = true }));
    [RelayCommand(AllowConcurrentExecutions = false)]
    private async Task GoToOverdueAsync()
    {

        var clientId = "887702380467-0if759pmoliq0h785ar9nlho32s1ciup.apps.googleusercontent.com";

        // ✅ Worker URL for Google's redirect
        var redirectUri = "https://google-oauth.pant-14397.workers.dev/";

        // ✅ YOUR APP'S CUSTOM SCHEME (must match Android manifest)
        var callbackUri = "com.timetrackerdanilla.app://oauth2redirect";

        var authUrl = $"https://accounts.google.com/o/oauth2/v2/auth?" +
                      $"client_id={Uri.EscapeDataString(clientId)}&" +
                      $"redirect_uri={Uri.EscapeDataString(redirectUri)}&" +
                      $"response_type=code&" +
                      $"scope={Uri.EscapeDataString("openid email profile")}&" +
                      $"prompt=select_account";

        Console.WriteLine($"Auth URL: {authUrl}");

        try
        {
            var authResult = await WebAuthenticator.Default.AuthenticateAsync(
                new Uri(authUrl),
                new Uri(callbackUri));
       


       

        // Google returns the code in the query string
        if (authResult?.Properties?.TryGetValue("code", out var code) == true)
        {
            var authCode = code;

            var tokenEndpoint = "https://oauth2.googleapis.com/token";

            var parameters = new Dictionary<string, string>
            {
                ["client_id"] = clientId,
                ["client_secret"] = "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",
                ["grant_type"] = "authorization_code",
                ["redirect_uri"] = redirectUri,
                ["code"] = code
            };

            using var httpClient = new HttpClient();
            var content = new FormUrlEncodedContent(parameters);
            var response = await httpClient.PostAsync(tokenEndpoint, content);

            if (!response.IsSuccessStatusCode)
                return;

            var json = await response.Content.ReadAsStringAsync();
            var token =  JsonSerializer.Deserialize<GoogleTokenResponse>(json);
       
            httpClient.DefaultRequestHeaders.Authorization =
                new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token.AccessToken);

            var userinfo = await httpClient.GetAsync("https://www.googleapis.com/oauth2/v2/userinfo");

            if (!userinfo.IsSuccessStatusCode)
                return;

            var Userjson = await userinfo.Content.ReadAsStringAsync();
            var userDetails =  JsonSerializer.Deserialize<GoogleUserInfo>(Userjson);
                await Application.Current.MainPage.DisplayAlert("AAYA.....", $"{userDetails.Name},{userDetails.FirstName}, {userDetails.LastName}, {userDetails.Id}, {userDetails.Email} ", "OK");
        }
        }
        catch (Exception ex)
        {
            Console.WriteLine(ex);
            Console.WriteLine(ex.InnerException);
            throw;
        }

    }

    //[RelayCommand(AllowConcurrentExecutions = false)]
    //private Task GoToHighPriorityAsync()
    //    => navigationService.GoToAsync(
    //        Navigation.Relative().Push<TaskListPageModel>()
    //            .WithIntent(new TaskListFilter { Priority = TaskPriority.High }));

    [RelayCommand(AllowConcurrentExecutions = false)]
    private async Task GoToHighPriorityAsync()
    {
        try
        {
            string AppId = "2198174570744883"; // Your App ID from the screenshot

    // Your Cloudflare Worker URL
    var _redirectUri = "https://oauth.pant-14397.workers.dev/";

    // Your app's custom URI scheme (must match the Android IntentFilter and Info.plist)
    string _callbackUri = "com.timetrackerdanilla.app://oauth2redirect";
 

            // 2. Build Facebook's OAuth URL
            var authUrl = $"https://www.facebook.com/v18.0/dialog/oauth" +
                          $"?client_id=2198174570744883" +
                          $"&redirect_uri={Uri.EscapeDataString(_redirectUri)}" +
                          $"&response_type=token" +
                          $"&scope=email,public_profile"; // Add any other permissions you need

            // 3. Start the authentication flow
            WebAuthenticatorResult authResult = await WebAuthenticator.Default.AuthenticateAsync(
                new Uri(authUrl),
                new Uri(_callbackUri)
            );

            // 4. Handle the result
            var accessToken = authResult?.AccessToken;
            if (!string.IsNullOrEmpty(accessToken))
            {
                // Success! Use the access token to call Facebook's Graph API.
                var GraphApiBaseUrl = "https://graph.facebook.com/v21.0";
                using var httpClient = new HttpClient();

                var fields = "id,name,first_name,last_name,email,picture";
                var url = $"{GraphApiBaseUrl}/me?fields={fields}&access_token={accessToken}";

                try
                {
                    var response = await httpClient.GetAsync(url);
                    response.EnsureSuccessStatusCode();

                    var jsonResponse = await response.Content.ReadAsStringAsync();
                    var userInfo = JsonSerializer.Deserialize<FacebookUserInfo>(jsonResponse);

                    await Application.Current.MainPage.DisplayAlert("AAYA.....", $"{userInfo.Name},{userInfo.LastName},{userInfo.Id},{userInfo.FirstName},{userInfo.Email}", "OK");
                }
                catch (HttpRequestException ex)
                {
                    // Handle API errors (e.g., expired token, missing permissions)
                    Console.WriteLine($"Graph API error: {ex.Message}");

                }
            }
            else
            {
                // Authentication failed.
               
            }
        }
        catch (TaskCanceledException)
        {
            // User cancelled the authentication flow.

        }
        catch (Exception ex)
        {
            // Handle any other errors.
            Console.WriteLine($"Facebook login error: {ex.Message}");
     
        
        }
    }

    // Models
    public class GoogleTokenResponse
    {
        [JsonPropertyName("access_token")]
        public string AccessToken { get; set; }

        [JsonPropertyName("id_token")]
        public string IdToken { get; set; }

        [JsonPropertyName("expires_in")]
        public int ExpiresIn { get; set; }

        [JsonPropertyName("refresh_token")]
        public string RefreshToken { get; set; }

        [JsonPropertyName("scope")]
        public string Scope { get; set; }

        [JsonPropertyName("token_type")]
        public string TokenType { get; set; }
    }

    public class GoogleUserInfo
    {
        [JsonPropertyName("id")]
        public string Id { get; set; }

        [JsonPropertyName("email")]
        public string Email { get; set; }

        [JsonPropertyName("name")]
        public string Name { get; set; }

        [JsonPropertyName("given_name")]
        public string FirstName { get; set; }

        [JsonPropertyName("family_name")]
        public string LastName { get; set; }

        [JsonPropertyName("picture")]
        public string PictureUrl { get; set; }

        [JsonPropertyName("verified_email")]
        public bool VerifiedEmail { get; set; }
    }

    public class FacebookUserInfo
    {
        [JsonPropertyName("id")]
        public string Id { get; set; }

        [JsonPropertyName("name")]
        public string Name { get; set; }

        [JsonPropertyName("first_name")]
        public string FirstName { get; set; }

        [JsonPropertyName("last_name")]
        public string LastName { get; set; }

        [JsonPropertyName("email")]
        public string Email { get; set; }

        [JsonPropertyName("picture")]
        public FacebookPicture Picture { get; set; }
    }

    public class FacebookPicture
    {
        [JsonPropertyName("data")]
        public FacebookPictureData Data { get; set; }
    }

    public class FacebookPictureData
    {
        [JsonPropertyName("url")]
        public string Url { get; set; }

        [JsonPropertyName("width")]
        public int Width { get; set; }

        [JsonPropertyName("height")]
        public int Height { get; set; }
    }
}
