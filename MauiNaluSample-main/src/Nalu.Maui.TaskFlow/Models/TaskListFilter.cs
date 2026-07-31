namespace TimeTracker.Models;

public enum TagMatchMode
{
    Or,
    And
}

public class TaskListFilter
{
    public string? Category { get; init; }
    public TaskPriority? Priority { get; init; }
    public bool? OverdueOnly { get; init; }
    public bool? IsCompleted { get; init; }

    // Dashboard intent: tasks due within the next N days (and not completed)
    public int? DueInNextDays { get; init; }

    public IReadOnlyList<string>? Tags { get; init; }
    public TagMatchMode TagMatchMode { get; init; } = TagMatchMode.Or;
}
