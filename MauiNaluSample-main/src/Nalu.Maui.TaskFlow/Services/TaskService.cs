using CommunityToolkit.Mvvm.Messaging;
using System.Collections.ObjectModel;
using System.Threading;
using TimeTracker.Models;


namespace TimeTracker.Services;


public class TaskService
{
    private readonly TaskPersistenceService _persistence;


    private readonly List<TaskItem> _tasks = [];
    private readonly List<TimeEntry> _timeEntries = [];

    private int _nextTaskId = 1;
    private int _nextTimeEntryId = 1;

    private readonly SemaphoreSlim _initGate = new(1, 1);
    private bool _isInitialized;

    public TaskService(TaskPersistenceService persistence)
    {
        _persistence = persistence;
        // Do NOT block sync-context in constructor (can deadlock on mobile during splash -> App transition).
    }

    /// <summary>
    /// Initializes DB + loads tasks/time entries into memory.
    /// Safe to call multiple times.
    /// </summary>
    public async Task EnsureInitializedAsync()
    {
        if (_isInitialized) return;

        await _initGate.WaitAsync();
        try
        {
            if (_isInitialized) return;

            var seed = CreateSeedTasks();
            await _persistence.EnsureInitializedAsync();
            await _persistence.EnsureSeedAsync(seed);

            _tasks.Clear();
            _tasks.AddRange(await _persistence.LoadAllTasksAsync());

            _timeEntries.Clear();
            _timeEntries.AddRange(await _persistence.GetRecentTimeEntriesAsync(200));

            _nextTaskId = _tasks.Count == 0 ? 1 : (_tasks.Max(t => t.Id) + 1);
            _nextTimeEntryId = _timeEntries.Count == 0 ? 1 : (_timeEntries.Max(e => e.Id) + 1);

            _isInitialized = true;
        }
        finally
        {
            _initGate.Release();
        }
    }


    private static IEnumerable<TaskItem> CreateSeedTasks()
    {
        var tags = new[] { "Design", "Backend", "Frontend", "Bug", "Feature", "Docs", "Testing", "DevOps", "UX", "API" };
        var titles = new[]
        {
            "Set up CI/CD pipeline", "Design login screen", "Implement user auth",
            "Write unit tests for API", "Fix navigation crash", "Add pull-to-refresh",
            "Optimize database queries", "Create onboarding flow", "Update dependencies",
            "Refactor settings page", "Add dark mode support", "Implement push notifications",
            "Review PR #42", "Fix memory leak in list", "Add analytics tracking",
            "Design dashboard layout", "Implement search feature", "Add offline support",
            "Write API documentation", "Fix keyboard overlap issue", "Add haptic feedback",
            "Implement drag and drop", "Create splash screen", "Add biometric auth",
            "Optimize image loading", "Fix date picker bug", "Add swipe gestures",
            "Implement caching layer", "Update color scheme", "Add accessibility labels"
        };

        var categories = new[] { "Work", "Personal", "Chores", "Learning" };
        var random = new Random(42);

        var nextId = 1;

        for (var i = 0; i < 10; i++)
        {
            var titleBase = titles[i % titles.Length];
            var suffix = i >= titles.Length ? $" (v{i / titles.Length + 1})" : "";
            var daysOffset = random.Next(-5, 30);
            var taskTags = Enumerable.Range(0, random.Next(1, 4))
                .Select(_ => tags[random.Next(tags.Length)])
                .Distinct()
                .ToList();

            var status = (TimeTracker.Models.TaskStatus)random.Next(3);
            var estimated = TimeSpan.FromMinutes(random.Next(30, 240));
            var actual = TimeSpan.FromMinutes(random.Next(0, 180));

            var subtasksCount = random.Next(0, 6);
            var subtasks = Enumerable.Range(1, subtasksCount)
                .Select(idx => new SubtaskItem
                {
                    Id = idx,
                    Title = $"Subtask {idx}",
                    IsCompleted = random.NextDouble() < (status == TimeTracker.Models.TaskStatus.Done ? 0.8 : 0.35)
                })
                .ToList();

            yield return new TaskItem
            {
                Id = nextId++,
                Title = $"{titleBase}{suffix}",
                Description = $"Detailed description for: {titleBase}{suffix}. This task involves multiple steps and requires careful attention.",
                Priority = (TaskPriority)random.Next(3),
                IsCompleted = random.NextDouble() < 0.25,
                DueDate = DateTime.Today.AddDays(daysOffset),
                CreatedAt = DateTime.Now.AddDays(-random.Next(1, 60)),
                Tags = taskTags,
                EstimatedDuration = estimated,
                ActualDuration = actual,
                Category = categories[random.Next(categories.Length)],
                Status = status,
                Subtasks = subtasks,
                TotalTimeLogged = TimeSpan.FromMinutes(random.Next(0, 480))
            };
        }
    }


    public List<TaskItem> GetAllTasks() => [.. _tasks];

    public List<TaskItem> GetFilteredTasks(TaskListFilter? filter)
    {
        IEnumerable<TaskItem> query = _tasks;

        if (filter?.Priority is { } priority)
            query = query.Where(t => t.Priority == priority);

        if(filter?.IsCompleted is { } completed)
            query = query.Where(t=> t.IsCompleted == completed);

        if (filter?.OverdueOnly == true)
            query = query.Where(t => t.DueDate < DateTime.Today && !t.IsCompleted);

        if (filter?.DueInNextDays is { } dueInNextDays && dueInNextDays > 0)
        {
            var from = DateTime.Today;
            var toExclusive = DateTime.Today.AddDays(dueInNextDays);
            query = query.Where(t => t.DueDate >= from && t.DueDate < toExclusive && !t.IsCompleted);
        }


        if (filter?.Tags is { Count: > 0 } tags)
        {
            var selected = tags.Select(t => t.Trim()).Where(t => !string.IsNullOrWhiteSpace(t)).ToHashSet(StringComparer.OrdinalIgnoreCase);

            if (selected.Count > 0)
            {
                query = filter.TagMatchMode switch
                {
                    TagMatchMode.And => query.Where(t => selected.All(tag => t.Tags.Any(x => string.Equals(x, tag, StringComparison.OrdinalIgnoreCase)))),
                    _ => query.Where(t => t.Tags.Any(x => selected.Contains(x, StringComparer.OrdinalIgnoreCase)))
                };
            }
        }

        return query.ToList();
    }

    public TaskItem? GetTask(int id) => _tasks.FirstOrDefault(t => t.Id == id);

    public async Task UpdateTaskAsync(TaskItem task)
    {
        await EnsureInitializedAsync();

        var index = _tasks.FindIndex(t => t.Id == task.Id);
        if (index >= 0)
            _tasks[index] = task;

        await _persistence.UpsertTaskAsync(task);
        WeakReferenceMessenger.Default.Send(new TasksChangedMessage());
    }

    // Backward-compatible sync wrapper (avoid using from UI threads)
    public void UpdateTask(TaskItem task) => UpdateTaskAsync(task).GetAwaiter().GetResult();






    public async Task<TaskItem> CreateTaskAsync(string title, string description, TaskPriority priority, DateTime? dueDate, List<string>? tags)
    {
        var task = new TaskItem
        {
            Id = _nextTaskId++,
            Title = title,
            Description = description,
            Priority = priority,
            DueDate = dueDate,
            Tags = tags ?? []
        };

        _tasks.Insert(0, task);

        await _persistence.UpsertTaskAsync(task);
        WeakReferenceMessenger.Default.Send(new TasksChangedMessage());
        return task;
    }

    // Backward-compatible sync wrapper (avoid using from UI threads)
    public TaskItem CreateTask(string title, string description, TaskPriority priority, DateTime? dueDate, List<string>? tags)
        => CreateTaskAsync(title, description, priority, dueDate, tags).GetAwaiter().GetResult();



    public void ReorderTask(int taskId, int newIndex)
    {
        var task = _tasks.FirstOrDefault(t => t.Id == taskId);
        if (task is null) return;
        _tasks.Remove(task);
        _tasks.Insert(Math.Min(newIndex, _tasks.Count), task);
    }

    public int TotalTasks => _tasks.Count;
    public int CompletedTasks => _tasks.Count(t => t.IsCompleted);
    public int OverdueTasks => _tasks.Count(t => t.DueDate < DateTime.Today && !t.IsCompleted);
    public int HighPriorityTasks => _tasks.Count(t => t.Priority == TaskPriority.High && !t.IsCompleted);

    public async Task AddTimeEntryAsync(int taskId, TimeSpan duration)
    {
        await EnsureInitializedAsync();

        var task = _tasks.FirstOrDefault(t => t.Id == taskId);
        if (task is null) return;

        _timeEntries.Add(new TimeEntry
        {
            Id = _nextTimeEntryId++,
            TaskId = taskId,
            TaskTitle = task.Title,
            Duration = duration,
            LoggedAt = DateTime.Now
        });
        task.TotalTimeLogged += duration;

        await _persistence.AddTimeEntryAsync(taskId, task, duration);
        await _persistence.UpsertTaskAsync(task);
    }

    // Backward-compatible sync wrapper (avoid using from UI threads)
    public async Task AddTimeEntry(int taskId, TimeSpan duration) => await AddTimeEntryAsync(taskId, duration);

    public List<TimeEntry> GetRecentTimeEntries(int count = 20)
        => _timeEntries.OrderByDescending(e => e.LoggedAt).Take(count).ToList();

    public List<string> GetAllTags()
        => _tasks.SelectMany(t => t.Tags).Distinct().OrderBy(t => t).ToList();
}


public record TasksChangedMessage();