using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;

namespace TimeTracker.Models;

public partial class TaskItem : ObservableObject
{
    public int Id { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;

    public TaskPriority Priority { get; set; }
    public DateTime? DueDate { get; set; }
    public DateTime CreatedAt { get; set; } = DateTime.Now;

    public TimeSpan EstimatedDuration { get; set; }
    public TimeSpan ActualDuration { get; set; }
    public string Category { get; set; } = string.Empty;

    public TaskStatus Status { get; set; } = TaskStatus.Todo;

    public List<string> Tags { get; set; } = [];
    public List<SubtaskItem> Subtasks { get; set; } = [];

    public TimeSpan TotalTimeLogged { get; set; }

    [ObservableProperty]
    public partial bool IsCompleted { get; set; }

    [ObservableProperty]
    public partial bool IsExpanded { get; set; }

    [RelayCommand]
    private void ToggleExpand() => IsExpanded = !IsExpanded;
}
