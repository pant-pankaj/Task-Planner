using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using CommunityToolkit.Mvvm.Messaging;
using System.Collections.ObjectModel;
using System.Collections.Specialized;
using System.ComponentModel;
using TimeTracker.Models;
using TimeTracker.Services;

namespace TimeTracker.PageModels;

public class ReplaceableObservableCollection<T> : ObservableCollection<T>
{
    public ReplaceableObservableCollection(IEnumerable<T> items) : base(items) { }

    public void ReplaceAll(IEnumerable<T> items)
    {
        // Use the protected Items property (IList<T>) to bypass individual notifications
        var innerList = Items;
        innerList.Clear();
        foreach (var item in items)
        {
            innerList.Add(item);
        }

        // It's fundamental to update count and indexer first, then send the notification changed event args
        OnPropertyChanged(new PropertyChangedEventArgs(nameof(Count)));
        OnPropertyChanged(new PropertyChangedEventArgs("Item[]"));
        OnCollectionChanged(new NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction.Reset));
    }
}

public enum TaskListSortMode
{
    RecentlyEdited,
    DueDate,
    Priority
}

public partial class TaskListPageModel : ObservableObject, IEnteringAware, IEnteringAware<TaskListFilter>
{
    private readonly INavigationService _navigationService;
    private readonly TaskService _taskService;
    private TaskListFilter? _activeFilter;

    [ObservableProperty]
    private string _pageTitle = "All Tasks";

    [ObservableProperty]
    private string _searchText = string.Empty;

    [ObservableProperty]
    private TaskListSortMode _selectedSortMode = TaskListSortMode.RecentlyEdited;

    [ObservableProperty]
    private string _activeFilterSummary = "No filters";

    public ReplaceableObservableCollection<TaskItem> Tasks { get; }

    public IVirtualScrollAdapter Adapter { get; }

    [ObservableProperty]
    private bool _isRefreshing;

    public TaskListPageModel(INavigationService navigationService, TaskService taskService)
    {
        _navigationService = navigationService;
        _taskService = taskService;
        Tasks = new ReplaceableObservableCollection<TaskItem>([]);
        Adapter = VirtualScroll.CreateObservableCollectionAdapter(Tasks);
        WeakReferenceMessenger.Default.Unregister<TasksChangedMessage>(this);
        WeakReferenceMessenger.Default.Register<TaskListPageModel, TasksChangedMessage>(this, (r, m) =>
        {
            MainThread.BeginInvokeOnMainThread(() => r.LoadTasks());
        });
    }

    public async ValueTask OnEnteringAsync()
    {
        _activeFilter = null;
        PageTitle = "All Tasks";
        await _taskService.EnsureInitializedAsync();
        LoadTasks();
    }



    public async ValueTask OnEnteringAsync(TaskListFilter intent)
    {
        _activeFilter = intent;
        PageTitle = intent switch
        {
            { OverdueOnly: true } => "⚠️ Overdue Tasks",
            { Priority: TaskPriority.High } => "🔴 High Priority",
            { Priority: TaskPriority.Medium } => "🟡 Medium Priority",
            { Priority: TaskPriority.Low } => "🟢 Low Priority",
            { IsCompleted: true} => "Completed Tasks",
            _ => "All Tasks"
        };
        await _taskService.EnsureInitializedAsync();
        LoadTasks();
    }

   
    // Search + sort are applied via explicit UI events/commands (no ObservableProperty partial hooks)

    private void LoadTasks()
    {
        IEnumerable<TaskItem> query = _taskService.GetFilteredTasks(_activeFilter);

        // Search (title/description/tags)
        if (!string.IsNullOrWhiteSpace(SearchText))
        {
            var needle = SearchText.Trim();

            query = query.Where(t =>
                t.Title.Contains(needle, StringComparison.OrdinalIgnoreCase) ||
                t.Description.Contains(needle, StringComparison.OrdinalIgnoreCase) ||
                (t.Tags?.Any(tag => tag.Contains(needle, StringComparison.OrdinalIgnoreCase)) ?? false));
        }

        // Sorting
        query = SelectedSortMode switch
        {
            TaskListSortMode.DueDate => query.OrderBy(t => t.DueDate ?? DateTime.MaxValue),
            TaskListSortMode.Priority => query
                .OrderByDescending(t => t.Priority)
                .ThenBy(t => t.DueDate ?? DateTime.MaxValue),
            _ => query.OrderByDescending(t => t.CreatedAt) // RecentlyEdited (approx using CreatedAt)
        };

        Tasks.ReplaceAll(query);
        ActiveFilterSummary = BuildActiveFilterSummary();
    }

    private string BuildActiveFilterSummary()
    {
        var parts = new List<string>();

        if (_activeFilter is not null)
        {
            // Tags summary
            if (_activeFilter.Tags is { Count: > 0 } tags)
            {
                var mode = _activeFilter.TagMatchMode;
                var joiner = mode == TagMatchMode.And ? " AND " : " OR ";
                parts.Add($"Tags: {string.Join(joiner, tags)}");
            }

            // Priority summary
            if (_activeFilter.Priority is { } p)
                parts.Add($"Priority: {p}");

            // Overdue summary
            if (_activeFilter.OverdueOnly is true)
                parts.Add("Overdue only");
        }

        // Search/sort summary
        if (!string.IsNullOrWhiteSpace(SearchText))
            parts.Add($"Search: \"{SearchText.Trim()}\"");

        parts.Add($"Sort: {SelectedSortMode}");

        return parts.Count == 0 ? "No filters" : string.Join(" • ", parts);
    }

    [RelayCommand]
    private async Task RefreshAsync(Action completionCallback)
    {
        // Simulate pulling new data
        await _taskService.CreateTaskAsync(
            $"New task #{_taskService.TotalTasks + 1}",
            "Pulled from refresh",
            (TaskPriority)Random.Shared.Next(3),
            DateTime.Today.AddDays(Random.Shared.Next(1, 14)),
            ["New"]);

        LoadTasks();
        completionCallback();
    }


    [RelayCommand]
    private void SetSortMode(TaskListSortMode mode)
    {
        SelectedSortMode = mode;
        LoadTasks();
    }

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task EditTaskAsync(TaskItem task)
        => _navigationService.GoToAsync(
            Navigation.Relative().Push<TaskEditorPageModel>()
                .WithIntent(task.Id));

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task AddTaskAsync()
        => _navigationService.GoToAsync(
            Navigation.Relative().Push<TaskEditorPageModel>());

    [RelayCommand]
    private async Task ToggleComplete(TaskItem task)
    {
        task.IsCompleted = !task.IsCompleted;

        // Ensure persistence completes before reloading/re-binding, so the list reflects the latest state.
        await _taskService.UpdateTaskAsync(task);

        // Task completion affects filters/sorting, so refresh after persistence.
        LoadTasks();
    }



}
