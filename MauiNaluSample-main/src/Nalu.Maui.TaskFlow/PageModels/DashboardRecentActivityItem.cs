using System;

namespace TimeTracker.PageModels;

public class DashboardRecentActivityItem
{
    public int TaskId { get; init; }
    public string Title { get; init; } = string.Empty;
    public DateTime Timestamp { get; init; }
    public bool IsCompleted { get; init; }
}

