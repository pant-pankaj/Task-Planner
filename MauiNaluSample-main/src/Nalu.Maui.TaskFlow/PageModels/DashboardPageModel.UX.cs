using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using TimeTracker.Models;
using TimeTracker.Services;

using TimeTracker.PageModels;


namespace TimeTracker.PageModels;


public partial class DashboardPageModel
{
    // fields/properties in DashboardPageModel.UX.cs belong to the same partial type as DashboardPageModel.cs

    [ObservableProperty]
    private double _completionPercentage;

    // Donut segment ratios (0..1). Must sum to 1 (Remaining is computed as fallback).
    [ObservableProperty]
    private double _completedRatio;

    [ObservableProperty]
    private double _overdueRatio;

    [ObservableProperty]
    private double _dueSoonRatio;

    [ObservableProperty]
    private double _highPriorityRatio;

    [ObservableProperty]
    private double _remainingRatio;



    [ObservableProperty]
    private string _lastUpdatedText = string.Empty;

    [ObservableProperty]
    private int _dueSoonTasks;

    // Recent activity summaries
    [ObservableProperty]
    private string _lastCreatedTaskText = string.Empty;

    [ObservableProperty]
    private string _lastCompletedTaskText = string.Empty;


    [ObservableProperty]
    private bool _isEmptyState;

    [ObservableProperty]
    private bool _isNotEmptyState;



    public void RefreshDashboardExtras()
    {
        // Donut ratios
        var total = taskService.TotalTasks;
        if (total <= 0)
        {
            CompletedRatio = 0;
            OverdueRatio = 0;
            DueSoonRatio = 0;
            HighPriorityRatio = 0;
            RemainingRatio = 0;
        }
        else
        {
            // IMPORTANT: these are non-overlapping segments.
            // Completed: completed tasks
            // Overdue: not completed AND due date < today
            // Due soon: not completed AND due date in next N days
            // High priority: not completed AND high priority
            // Remaining: all others (not completed, not overdue, not due soon, not high priority)

            var completed = taskService.GetAllTasks().Count(t => t.IsCompleted);
            var overdue = taskService.GetAllTasks().Count(t => !t.IsCompleted && t.DueDate < DateTime.Today);
            var dueSoon = taskService.GetAllTasks().Count(t => !t.IsCompleted && t.DueDate >= DateTime.Today && t.DueDate <= DateTime.Today.AddDays(DueSoonDays));
            var highPriority = taskService.GetAllTasks().Count(t => !t.IsCompleted && t.Priority == TaskPriority.High);

            CompletedRatio = completed / (double)total;
            OverdueRatio = overdue / (double)total;
            DueSoonRatio = dueSoon / (double)total;
            HighPriorityRatio = highPriority / (double)total;

            var sum = CompletedRatio + OverdueRatio + DueSoonRatio + HighPriorityRatio;
            RemainingRatio = Math.Max(0, 1 - sum);
            //CompletedRatio = 0.5;
            //OverdueRatio = 0.1;
            //DueSoonRatio = 0.1;
            //HighPriorityRatio = 0.3;
            //RemainingRatio = 0;
            

        }


        // Empty state
        IsEmptyState = taskService.TotalTasks == 0;
        IsNotEmptyState = !IsEmptyState;


        // Completion % based on completed vs total tasks
        if (taskService.TotalTasks <= 0)
        {
            CompletionPercentage = 0;
        }
        else
        {
            CompletionPercentage = taskService.CompletedTasks * 100.0 / taskService.TotalTasks;
        }

        // Due soon count (computed from in-memory tasks via existing filter)
        _dueSoonTasks = taskService.GetFilteredTasks(new TaskListFilter
        {
            DueInNextDays = DueSoonDays
        }).Count;

        // Lightweight “last updated” text. We can extend later using DB timestamps.
        LastUpdatedText = "Updated just now";

        // Recent activity summaries (computed from in-memory tasks)
        var all = taskService.GetAllTasks();

        var lastCreated = all
            .OrderByDescending(t => t.CreatedAt)
            .FirstOrDefault();

        LastCreatedTaskText = lastCreated is null
            ? "—"
            : $"{lastCreated.Title} ({lastCreated.CreatedAt:MMM dd})";

        var lastCompleted = all
            .Where(t => t.IsCompleted)
            .OrderByDescending(t => t.DueDate ?? DateTime.MinValue)
            .FirstOrDefault();

        LastCompletedTaskText = lastCompleted is null
            ? "—"
            : $"{lastCompleted.Title} ({(lastCompleted.DueDate ?? lastCompleted.CreatedAt):MMM dd})";
    }

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToNewTaskAsync()
        => navigationService.GoToAsync(
            Navigation.Relative().Push<TaskEditorPageModel>());

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToDueSoonAsync()
        => navigationService.GoToAsync(
            Navigation.Relative().Push<TaskListPageModel>()
                .WithIntent(new TaskListFilter { DueInNextDays = DueSoonDays }));


    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToCompletedAsync()
        => navigationService.GoToAsync(
            Navigation.Relative().Push<TaskListPageModel>()
                .WithIntent(new TaskListFilter { IsCompleted = true }));



    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToRecentActivityAsync()
        // For now, go to task list with “recently edited” sort (TaskListPageModel default)
        => navigationService.GoToAsync(
            Navigation.Relative().Push<TaskListPageModel>());

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task GoToTimeLogAsync()
        => navigationService.GoToAsync(
            Navigation.Relative().Push<TimeLogPageModel>());

    [RelayCommand(AllowConcurrentExecutions = false)]
    private Task RefreshAsync()
    {
        RefreshDashboardExtras();
        return Task.CompletedTask;
    }
}






