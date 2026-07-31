using TimeTracker.Models;

namespace TimeTracker.Services;

public sealed class TaskPersistenceService

{
    private readonly TaskDbFactory _dbFactory;

    public TaskPersistenceService(TaskDbFactory dbFactory)
    {
        _dbFactory = dbFactory;
    }

    public async Task EnsureInitializedAsync()
    {
        var db = _dbFactory.CreateTaskDb();
        await Task.Run(async () => await db.InitializeAsync());
    
    }

    public async Task<List<TaskItem>> LoadAllTasksAsync()
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();
        return await db.GetAllTasksAsync();
    }

    public async Task<TaskItem?> LoadTaskAsync(int id)
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();
        return await db.GetTaskAsync(id);
    }

    public async Task<int> GetTaskCountAsync()
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();
        return await db.GetTaskCountAsync();
    }

    public async Task UpsertTaskAsync(TaskItem task)
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();
        await db.UpsertTaskAsync(task);
    }

    public async Task AddTimeEntryAsync(int taskId, TaskItem task, TimeSpan duration)
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();
        await db.AddTimeEntryAsync(taskId, task.Title, duration);
    }

    public async Task<List<TimeEntry>> GetRecentTimeEntriesAsync(int count)
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();
        return await db.GetRecentTimeEntriesAsync(count);
    }

    public async Task EnsureSeedAsync(IEnumerable<TaskItem> seedTasks)
    {
        var db = _dbFactory.CreateTaskDb();
        await db.InitializeAsync();

        var count = await db.GetTaskCountAsync();
        if (count > 0)
            return;

        await db.InsertSeedAsync(seedTasks);
    }
}

