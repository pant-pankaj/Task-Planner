using System.Collections.ObjectModel;
using System.Collections.Specialized;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Nalu;
using TimeTracker.Models;
using TimeTracker.PopupModels;
using TimeTracker.Services;


namespace TimeTracker.PageModels;

public partial class TaskEditorPageModel : ObservableObject, IEnteringAware, IEnteringAware<int>, ILeavingGuard
{
    private readonly INavigationService _navigationService;
    private readonly IDispatcher _dispatcher;
    private readonly TaskService _taskService;
    private int? _editingTaskId;
    private bool _isDirty;
    private bool _isSaving;

    [ObservableProperty]
    private string _pageTitle = "New Task";

    [ObservableProperty]
    private bool _isNewTask = true;

    public bool IsEditTask => !_isNewTask;

    [ObservableProperty]
    private string _taskEditorSearchText = string.Empty;

    [ObservableProperty]
    private string _title = string.Empty;

    [ObservableProperty]
    private string _description = string.Empty;

    [ObservableProperty]
    private int _selectedPriorityIndex = 1; // 0=High, 1=Medium, 2=Low

    [ObservableProperty]
    private DateTime _dueDate = DateTime.Today.AddDays(7);

    [ObservableProperty]
    private string _tagsText = string.Empty;

    // Rich editor additions
    // Stored in the same existing fields (minutes total as TimeSpan)
    [ObservableProperty]
    private TimeSpan _estimatedDuration = TimeSpan.FromHours(1);

    [ObservableProperty]
    private TimeSpan _actualDuration = TimeSpan.Zero;

    // TimePicker UX for durations (hours+minutes). Store as TimeSpan in VM.
    // TimePicker.Time is a TimeSpan.
    [ObservableProperty]
    private TimeSpan _estimatedDurationTime;

    [ObservableProperty]
    private TimeSpan _actualDurationTime;


    public string EstimatedDurationText => FormatDuration(EstimatedDuration);
    public string ActualDurationText => FormatDuration(ActualDuration);

    private static string FormatDuration(TimeSpan duration)
    {
        var totalMinutes = (int)Math.Round(duration.TotalMinutes);
        if (totalMinutes < 0) totalMinutes = 0;

        var hours = totalMinutes / 60;
        var minutes = totalMinutes % 60;

        // e.g. "4 hours 15 minutes"
        return $"{hours} hours {minutes} minutes";
    }


    private void SyncTimeFromDurations()
    {
        // TimePicker.Time is a TimeSpan. Treat it as a duration.
        EstimatedDurationTime = EstimatedDuration;
        ActualDurationTime = ActualDuration;
    }

    private void SyncDurationsFromTime()
    {
        EstimatedDuration = EstimatedDurationTime;
        ActualDuration = ActualDurationTime;
    }

    partial void OnEstimatedDurationTimeChanged(TimeSpan value)
    {
        MarkDirty();
        SyncDurationsFromTime();
        OnPropertyChanged(nameof(EstimatedDurationText));
        OnPropertyChanged(nameof(ActualVsEstimatedStrokeColor));
        OnPropertyChanged(nameof(ActualVsEstimatedTextColor));
    }

    partial void OnActualDurationTimeChanged(TimeSpan value)
    {
        MarkDirty();
        SyncDurationsFromTime();
        OnPropertyChanged(nameof(ActualDurationText));
        OnPropertyChanged(nameof(ActualVsEstimatedStrokeColor));
        OnPropertyChanged(nameof(ActualVsEstimatedTextColor));
    }



    public Color ActualVsEstimatedStrokeColor
    {
        get
        {
            var diff = ActualDuration - EstimatedDuration;
            if (diff > TimeSpan.Zero)
                return Color.FromArgb("#E53935"); // Actual > Estimated
            if (diff < TimeSpan.Zero)
                return Color.FromArgb("#FB8C00"); // Actual < Estimated
            return Color.FromArgb("#2E7D32"); // equal
        }
    }

    public Color ActualVsEstimatedTextColor
    {
        get
        {
            var diff = ActualDuration - EstimatedDuration;
            if (diff > TimeSpan.Zero)
                return Color.FromArgb("#E53935");
            if (diff < TimeSpan.Zero)
                return Color.FromArgb("#FB8C00");
            return Color.FromArgb("#2E7D32");
        }
    }



    [ObservableProperty]
    private string _category = string.Empty;


    [ObservableProperty]
    private int _selectedStatusIndex = 0; // 0=Todo, 1=InProgress, 2=Done

    // Tag chips UX (type-to-add + suggestions)
    [ObservableProperty]
    private string _tagsInputText = string.Empty;

    public ObservableCollection<string> TagsChips { get; } = new();

    public ObservableCollection<string> TagSuggestions { get; } = new();

    [ObservableProperty]
    private string _newSubtaskTitle = string.Empty;

    public ObservableCollection<SubtaskItem> Subtasks { get; } = new();

    private static readonly TaskPriority[] PriorityValues = [TaskPriority.High, TaskPriority.Medium, TaskPriority.Low];
    private static readonly TimeTracker.Models.TaskStatus[] StatusValues =
        [TimeTracker.Models.TaskStatus.Todo, TimeTracker.Models.TaskStatus.InProgress, TimeTracker.Models.TaskStatus.Done];

    private TaskPriority SelectedPriority
    {
        get => _selectedPriorityIndex >= 0 && _selectedPriorityIndex < PriorityValues.Length
            ? PriorityValues[_selectedPriorityIndex]
            : TaskPriority.Medium;
        set => _selectedPriorityIndex = Array.IndexOf(PriorityValues, value) is var i and >= 0 ? i : 1;
    }



public TimeTracker.Models.TaskStatus SelectedStatus
{
    get => SelectedStatusIndex >= 0 && SelectedStatusIndex < StatusValues.Length
        ? StatusValues[SelectedStatusIndex]
        : TimeTracker.Models.TaskStatus.Todo;
    set
    {
        int targetIndex = Array.IndexOf(StatusValues, value);
        
        // FIX: Assign to the capital 'S' Public Property generated by the Toolkit!
        SelectedStatusIndex = targetIndex >= 0 ? targetIndex : 0;
    }
}

    // private TimeTracker.Models.TaskStatus SelectedStatus
    // {
    //     get => _selectedStatusIndex >= 0 && _selectedStatusIndex < StatusValues.Length
    //         ? StatusValues[_selectedStatusIndex]
    //         : TimeTracker.Models.TaskStatus.Todo;
    //     set => _selectedStatusIndex = Array.IndexOf(StatusValues, value) is var i and >= 0 ? i : 0;
    // }

    // Segmented priority button colors
    public Color HighBg => _selectedPriorityIndex == 0 ? Color.FromArgb("#E53935") : Colors.Transparent;
    public Color MediumBg => _selectedPriorityIndex == 1 ? Color.FromArgb("#FB8C00") : Colors.Transparent;
    public Color LowBg => _selectedPriorityIndex == 2 ? Color.FromArgb("#43A047") : Colors.Transparent;
    public Color HighFg => _selectedPriorityIndex == 0 ? Colors.White : Color.FromArgb("#E53935");
    public Color MediumFg => _selectedPriorityIndex == 1 ? Colors.White : Color.FromArgb("#FB8C00");
    public Color LowFg => _selectedPriorityIndex == 2 ? Colors.White : Color.FromArgb("#43A047");

    public TaskEditorPageModel(INavigationService navigationService, IDispatcher dispatcher, TaskService taskService)
    {
        _navigationService = navigationService;
        _dispatcher = dispatcher;
        _taskService = taskService;
    }

    public ValueTask OnEnteringAsync()
    {
        _editingTaskId = null;
        PageTitle = "New Task";
        IsNewTask = true;
        OnPropertyChanged(nameof(IsEditTask));

        Title = string.Empty;
        Description = string.Empty;
        SelectedPriority = TaskPriority.Medium;
        DueDate = DateTime.Today.AddDays(7);

        TagsText = string.Empty;
        TagsChips.Clear();
        TagSuggestions.Clear();
        TagsInputText = string.Empty;

        // Populate suggestions immediately for the New Task page
        RefreshTagSuggestions();

        EstimatedDuration = TimeSpan.FromHours(1);
        ActualDuration = TimeSpan.Zero;
        SyncTimeFromDurations();


        Category = string.Empty;
        SelectedStatus = TimeTracker.Models.TaskStatus.Todo;

        Subtasks.Clear();
        NewSubtaskTitle = string.Empty;

        _isDirty = false;
        NotifyPriorityColors();
        OnPropertyChanged(nameof(ActualVsEstimatedStrokeColor));
        OnPropertyChanged(nameof(ActualVsEstimatedTextColor));
        return ValueTask.CompletedTask;
    }



    public ValueTask OnEnteringAsync(int taskId)

    {
        _editingTaskId = taskId;
        PageTitle = "Edit Task";
        IsNewTask = false;
        OnPropertyChanged(nameof(IsEditTask));

        var task = _taskService.GetTask(taskId);
        if (task is not null)
        {
            Title = task.Title;
            SelectedStatus = task.Status;
            Description = task.Description;
            SelectedPriority = task.Priority;
            DueDate = task.DueDate ?? DateTime.Today.AddDays(7);
            TagsText = string.Join(", ", task.Tags);

            TagsChips.Clear();
            foreach (var tag in task.Tags)
                TagsChips.Add(tag);

            TagSuggestions.Clear();
            TagsInputText = string.Empty;
            RefreshTagSuggestions();

            EstimatedDuration = task.EstimatedDuration;
            ActualDuration = task.ActualDuration;
            SyncTimeFromDurations();

            Category = task.Category;
            


            Subtasks.Clear();
            foreach (var st in task.Subtasks)
            {
                Subtasks.Add(new SubtaskItem
                {
                    Id = st.Id,
                    Title = st.Title,
                    IsCompleted = st.IsCompleted
                });
            }
            var abc = SelectedStatusIndex;
            NewSubtaskTitle = string.Empty;
        }

        _isDirty = false;
        NotifyPriorityColors();
        return ValueTask.CompletedTask;
    }

    private void NotifyPriorityColors()
    {
        OnPropertyChanged(nameof(HighBg));
        OnPropertyChanged(nameof(MediumBg));
        OnPropertyChanged(nameof(LowBg));
        OnPropertyChanged(nameof(HighFg));
        OnPropertyChanged(nameof(MediumFg));
        OnPropertyChanged(nameof(LowFg));
    }

    private void MarkDirty() => _isDirty = true;


    partial void OnTitleChanged(string value) => MarkDirty();
    partial void OnDescriptionChanged(string value) => MarkDirty();

    partial void OnSelectedPriorityIndexChanged(int value)
    {
        MarkDirty();
        OnPropertyChanged(nameof(HighBg));
        OnPropertyChanged(nameof(MediumBg));
        OnPropertyChanged(nameof(LowBg));
        OnPropertyChanged(nameof(HighFg));
        OnPropertyChanged(nameof(MediumFg));
        OnPropertyChanged(nameof(LowFg));
    }

    partial void OnDueDateChanged(DateTime value) => MarkDirty();
    partial void OnTagsTextChanged(string value) => MarkDirty();
    partial void OnTagsInputTextChanged(string value)
    {
        // Suggestions should react to typing, but keep dirty tracking only when tags actually change
        RefreshTagSuggestions();
    }

    partial void OnEstimatedDurationChanged(TimeSpan value)
    {
        MarkDirty();
        SyncTimeFromDurations();

        OnPropertyChanged(nameof(EstimatedDurationText));
        OnPropertyChanged(nameof(ActualVsEstimatedStrokeColor));
        OnPropertyChanged(nameof(ActualVsEstimatedTextColor));
    }

    partial void OnActualDurationChanged(TimeSpan value)
    {
        MarkDirty();
        SyncTimeFromDurations();

        OnPropertyChanged(nameof(ActualDurationText));
        OnPropertyChanged(nameof(ActualVsEstimatedStrokeColor));
        OnPropertyChanged(nameof(ActualVsEstimatedTextColor));
    }


    partial void OnCategoryChanged(string value) => MarkDirty();
    partial void OnSelectedStatusIndexChanged(int value)
    {
        MarkDirty();
        // Force UI refresh for status trigger visuals
        OnPropertyChanged(nameof(SelectedStatusIndex));
    }
    partial void OnNewSubtaskTitleChanged(string value) => MarkDirty();

    [RelayCommand]
    private void SelectPriority(string indexStr) => SelectedPriorityIndex = int.Parse(indexStr);

    [RelayCommand]
    private void SelectStatus(string indexStr) => SelectedStatusIndex = int.Parse(indexStr);

    private void SyncTagsTextFromChips()
    {
        TagsText = string.Join(", ", TagsChips);
    }

    private void RefreshTagSuggestions()
    {
        var allTags = _taskService.GetAllTags();

        var query = (TagsInputText ?? string.Empty).Trim();

        IEnumerable<string> filtered = allTags;

        if (!string.IsNullOrWhiteSpace(query))
            filtered = filtered.Where(t => t.Contains(query, StringComparison.OrdinalIgnoreCase));

        // Remove already-selected tags
        filtered = filtered.Where(t => !TagsChips.Contains(t));

        TagSuggestions.Clear();
        foreach (var t in filtered.Take(12))
            TagSuggestions.Add(t);
    }

    [RelayCommand]
    private void SelectTagSuggestion(string tag)
    {
        if (string.IsNullOrWhiteSpace(tag))
            return;

        // Toggle selection in the multi-select tags UI
        if (TagsChips.Contains(tag))
        {
            TagsChips.Remove(tag);
        }
        else
        {
            TagsChips.Add(tag);
        }

        SyncTagsTextFromChips();
        TagSuggestions.Clear();
        RefreshTagSuggestions();
        MarkDirty();
    }

    // Keep command for backward-compat with the old UI button (now removed)
    [RelayCommand]
    private void AddTagFromInput()
    {
        var tag = (TagsInputText ?? string.Empty).Trim();
        if (string.IsNullOrWhiteSpace(tag))
            return;

        if (!TagsChips.Contains(tag))
        {
            TagsChips.Add(tag);
            SyncTagsTextFromChips();
            MarkDirty();
        }

        TagsInputText = string.Empty;
        TagSuggestions.Clear();
        RefreshTagSuggestions();
    }


    [RelayCommand]
    private void RemoveTag(string tag)
    {
        if (string.IsNullOrWhiteSpace(tag))
            return;

        TagsChips.Remove(tag);
        SyncTagsTextFromChips();

        RefreshTagSuggestions();
        MarkDirty();
    }

    [RelayCommand]
    private void AddSubtask()
    {
        var title = NewSubtaskTitle?.Trim();
        if (string.IsNullOrWhiteSpace(title))
            return;

        var nextId = Subtasks.Count == 0 ? 1 : (Subtasks.Max(s => s.Id) + 1);

        Subtasks.Add(new SubtaskItem
        {
            Id = nextId,
            Title = title,
            IsCompleted = false
        });

        NewSubtaskTitle = string.Empty;
        MarkDirty();
    }

    [RelayCommand]
    private void ToggleSubtaskCompleted(SubtaskItem subtask)
    {
        if (subtask is null) return;
        subtask.IsCompleted = !subtask.IsCompleted;
        MarkDirty();
    }

    [RelayCommand]
    private void DeleteSubtask(SubtaskItem subtask)
    {
        if (subtask is null) return;
        Subtasks.Remove(subtask);
        MarkDirty();
    }


    public async ValueTask<bool> CanLeaveAsync()
    {
        if (!_isDirty || _isSaving)
            return true;

        var discardChanges = await _navigationService
            .ResolveIntentAsync<DiscardChangesPopupModel, bool>(new DiscardIntent());

        if (discardChanges)
        {
            await _navigationService.GoToAsync(
                Navigation.Relative(NavigationBehavior.DefaultImmediateIgnoreGuards).Pop());
        }

        return false;
    }

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToNewTask()
        => _navigationService.GoToAsync(
            Navigation.Relative().Push<TaskEditorPageModel>());

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoBackAsync()
        => _navigationService.GoToAsync(
            Navigation.Relative(NavigationBehavior.DefaultImmediateIgnoreGuards).Pop());

    [RelayCommand(AllowConcurrentExecutions = false)]
    private async Task SaveAsync()
    {
        if (string.IsNullOrWhiteSpace(Title)) return;

        _isSaving = true;

        var tags = TagsText
            .Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
            .ToList();

        var subtasks = Subtasks
            .Where(st => !string.IsNullOrWhiteSpace(st.Title))
            .Select(st => new SubtaskItem
            {
                Id = st.Id,
                Title = st.Title.Trim(),
                IsCompleted = st.IsCompleted
            })
            .ToList();

        if (_editingTaskId.HasValue)
        {
            var task = _taskService.GetTask(_editingTaskId.Value);
            if (task is not null)
            {
                task.Title = Title;
                task.Description = Description;
                task.Priority = SelectedPriority;
                task.DueDate = DueDate;
                task.Tags = tags;

                task.EstimatedDuration = EstimatedDuration;
                task.ActualDuration = ActualDuration;
                task.Category = Category;
                // Persist status based on the selected index (Todo/1=InProgress/2=Done)
                task.Status = _selectedStatusIndex switch
                {
                    0 => TimeTracker.Models.TaskStatus.Todo,
                    1 => TimeTracker.Models.TaskStatus.InProgress,
                    2 => TimeTracker.Models.TaskStatus.Done,
                    _ => TimeTracker.Models.TaskStatus.Todo
                };
                task.Subtasks = subtasks;

                await _taskService.UpdateTaskAsync(task);
            }
        }
        else
        {
            var created = await _taskService.CreateTaskAsync(Title, Description, SelectedPriority, DueDate, tags);


            created.EstimatedDuration = EstimatedDuration;
            created.ActualDuration = ActualDuration;
            created.Category = Category;
            // Persist status based on selected index (Todo/1=InProgress/2=Done)
            created.Status = _selectedStatusIndex switch
            {
                0 => TimeTracker.Models.TaskStatus.Todo,
                1 => TimeTracker.Models.TaskStatus.InProgress,
                2 => TimeTracker.Models.TaskStatus.Done,
                _ => TimeTracker.Models.TaskStatus.Todo
            };
            created.Subtasks = subtasks;

            await _taskService.UpdateTaskAsync(created);

        }

        _isDirty = false;
        await _navigationService.GoToAsync(Navigation.Relative().Pop());
    }
}
