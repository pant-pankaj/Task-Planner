using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using TimeTracker.Models;
using TimeTracker.Services;

namespace TimeTracker.PageModels;

public partial class TagChip : ObservableObject
{
    public string Name { get; }

    [ObservableProperty]
    private bool _isSelected;

    public TagChip(string name) => Name = name;
}

public partial class SettingsPageModel : ObservableObject, IAppearingAware
{
    private readonly TaskService _taskService;
    private readonly INavigationService _navigationService;

    public ObservableCollection<TagChip> TagChips { get; } = [];

    [ObservableProperty]
    private bool _isDarkMode;

    partial void OnIsDarkModeChanged(bool value)
    {
        if (Application.Current is not null)
        {
            Application.Current.UserAppTheme = value ? AppTheme.Dark : AppTheme.Light;
        }
    }

    [ObservableProperty]
    private bool _showAbout;
    [ObservableProperty]
    private bool _showStarted;
    [ObservableProperty]
    private bool _showFAQ;
    [ObservableProperty]
    private bool _showPrivacy;
    [ObservableProperty]
    private bool _showHelp;

    [ObservableProperty]
    private string _appVersion = "Time Tracker v1.0 — Powered by Danila Gifts";

    [ObservableProperty]
    private TagMatchMode _tagMatchMode = TagMatchMode.Or;

    public SettingsPageModel(TaskService taskService, INavigationService navigationService)
    {
        _taskService = taskService;
        _navigationService = navigationService;
        LoadTags();
    }

    public ValueTask OnAppearingAsync()
    {
        LoadTags();
        return ValueTask.CompletedTask;
    }

    private void LoadTags()
    {
        if (TagChips.Count > 0) return;
        foreach (var tag in _taskService.GetAllTags())
            TagChips.Add(new TagChip(tag));
    }

    private IReadOnlyList<string> GetSelectedTags()
        => TagChips.Where(c => c.IsSelected)
            .Select(c => c.Name)
            .ToList();

    private void NavigateToTasksForSelectedTags()
    {
        var selectedTags = GetSelectedTags();

        // If no tags are selected, keep the UX simple: go to "All Tasks"
        var intent = selectedTags.Count == 0
            ? new TaskListFilter()
            : new TaskListFilter
            {
                Tags = selectedTags,
                TagMatchMode = TagMatchMode
            };

        _navigationService.GoToAsync(
            Navigation.Relative().Push<TaskListPageModel>()
                .WithIntent(intent));
    }

    [RelayCommand]
    private void ToggleTag(TagChip chip)
    {
        chip.IsSelected = !chip.IsSelected;
        NavigateToTasksForSelectedTags();
    }

    [RelayCommand]
    private void SetTagMatchMode(string mode)
    {
        TagMatchMode = mode.Equals("and", StringComparison.OrdinalIgnoreCase)
            ? TagMatchMode.And
            : TagMatchMode.Or;

        // Update immediately when the mode changes (so results reflect OR/AND without re-toggling tags).
        NavigateToTasksForSelectedTags();
    }

    [RelayCommand]
    private void ToggleAbout()
    {
        ShowAbout = !ShowAbout;
    }
    [RelayCommand]
    private void ToggleStart()
    {
        ShowStarted = !ShowStarted;
    }
    [RelayCommand]
    private void ToggleFAQ()
    {
        ShowFAQ = !ShowFAQ;
    }
    [RelayCommand]
    private void TogglePrivacy()
    {
        ShowPrivacy = !ShowPrivacy;
    }
    [RelayCommand]
    private void ToggleHelp()
    {
        ShowHelp = !ShowHelp;
    }
}
