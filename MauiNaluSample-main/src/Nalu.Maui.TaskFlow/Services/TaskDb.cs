using System.Text.Json;
using SQLite;
using TimeTracker.Models;

namespace TimeTracker.Services;

public sealed class TaskDb
{
    private readonly SQLiteAsyncConnection _db;

    public TaskDb(SQLiteAsyncConnection db)
    {
        _db = db;
    }

    public async Task InitializeAsync()
    {
        // Fail fast: swallowing schema/init errors makes the app look like persistence is broken.
        await _db.CreateTableAsync<TaskRow>();
        await _db.CreateTableAsync<SubtaskRow>();
        await _db.CreateTableAsync<TimeEntryRow>();
    }

    public async Task<int> GetTaskCountAsync()
        => await _db.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM TaskRow");





    public async Task InsertSeedAsync(IEnumerable<TaskItem> tasks)
    {
        var taskList = tasks.ToList();

        // Batch insert to reduce overhead.
        var taskRows = taskList.Select(ToTaskRow).ToList();
        await _db.InsertAllAsync(taskRows);


        var subtaskRows = taskList
            .SelectMany(t => t.Subtasks.Select(st => new SubtaskRow
            {
                TaskId = t.Id,
                // subtask Id is not persisted as PK; DB assigns an autoincrement Id.
                Title = st.Title,
                IsCompleted = st.IsCompleted
            }))
            .ToList();

        if (subtaskRows.Count > 0)
            await _db.InsertAllAsync(subtaskRows);

        // Seed does not include time entries.
    }


    public async Task<List<TaskItem>> GetAllTasksAsync()
    {
        var taskRows = await _db.Table<TaskRow>().ToListAsync();
        if (taskRows.Count == 0)
            return [];

        var subtaskRows = await _db.Table<SubtaskRow>().ToListAsync();
        var grouped = subtaskRows.GroupBy(s => s.TaskId).ToDictionary(g => g.Key, g => g.ToList());

        return taskRows
            .Select(tr =>
            {
                grouped.TryGetValue(tr.Id, out var stRows);
                stRows ??= [];

                return FromTaskRow(tr, stRows);
            })
            .OrderByDescending(t => t.CreatedAt)
            .ToList();
    }

    public async Task<TaskItem?> GetTaskAsync(int id)
    {
        var taskRow = await _db.FindAsync<TaskRow>(id);
        if (taskRow is null) return null;
        var subtaskRows = await _db.Table<SubtaskRow>().Where(s => s.TaskId == id).ToListAsync();
        return FromTaskRow(taskRow, subtaskRows);
    }

    public async Task UpsertTaskAsync(TaskItem task)
    {
        // Upsert main task row
        await _db.InsertOrReplaceAsync(ToTaskRow(task));

        // Replace subtasks for this task
        await _db.ExecuteAsync("DELETE FROM SubtaskRow WHERE TaskId = ?", task.Id);


        if (task.Subtasks is { Count: > 0 })
        {
            var rows = task.Subtasks.Select(st => new SubtaskRow
            {
                TaskId = task.Id,
                // DB assigns an autoincrement Id.
                Title = st.Title,
                IsCompleted = st.IsCompleted
            }).ToList();

            await _db.InsertAllAsync(rows);
        }
    }

    public async Task DeleteAllTasksAsync()
    {
        await _db.DeleteAllAsync<TaskRow>();
        await _db.ExecuteAsync("DELETE FROM SubtaskRow");
        await _db.ExecuteAsync("DELETE FROM TimeEntryRow");

    }

    public async Task AddTimeEntryAsync(int taskId, string taskTitle, TimeSpan duration)
    {
        var entry = new TimeEntryRow
        {
            TaskId = taskId,
            TaskTitle = taskTitle,
            DurationTicks = duration.Ticks,
            LoggedAtTicks = DateTime.Now.Ticks
        };

        // Auto-increment Id via INTEGER PRIMARY KEY.
        await _db.InsertAsync(entry);
    }

    public async Task<List<TimeEntry>> GetRecentTimeEntriesAsync(int count)
    {
        var rows = await _db.Table<TimeEntryRow>()
            .OrderByDescending(r => r.LoggedAtTicks)
            .Take(count)
            .ToListAsync();

        return rows.Select(r => new TimeEntry
        {
            Id = r.Id,
            TaskId = r.TaskId,
            TaskTitle = r.TaskTitle,
            Duration = TimeSpan.FromTicks(r.DurationTicks),
            LoggedAt = new DateTime(r.LoggedAtTicks)
        }).ToList();
    }

    private static TaskRow ToTaskRow(TaskItem t)
    {
        return new TaskRow
        {
            Id = t.Id,
            Title = t.Title,
            Description = t.Description,
            Priority = (int)t.Priority,
            IsCompleted = t.IsCompleted,
            DueDateTicks = t.DueDate?.Ticks,
            CreatedAtTicks = t.CreatedAt.Ticks,
            TagsJson = JsonSerializer.Serialize(t.Tags ?? []),
            EstimatedDurationTicks = t.EstimatedDuration.Ticks,
            ActualDurationTicks = t.ActualDuration.Ticks,
            Category = t.Category,
            Status = (int)t.Status,
            TotalTimeLoggedTicks = t.TotalTimeLogged.Ticks
        };
    }

    private static TaskItem FromTaskRow(TaskRow tr, List<SubtaskRow> subtaskRows)
    {
        return new TaskItem
        {
            Id = tr.Id,
            Title = tr.Title,
            Description = tr.Description,
            Priority = (TaskPriority)tr.Priority,
            IsCompleted = tr.IsCompleted,
            DueDate = tr.DueDateTicks.HasValue ? new DateTime(tr.DueDateTicks.Value) : null,
            CreatedAt = new DateTime(tr.CreatedAtTicks),
            Tags = string.IsNullOrWhiteSpace(tr.TagsJson)
                ? []
                : (JsonSerializer.Deserialize<List<string>>(tr.TagsJson) ?? []),
            EstimatedDuration = TimeSpan.FromTicks(tr.EstimatedDurationTicks),
            ActualDuration = TimeSpan.FromTicks(tr.ActualDurationTicks),
            Category = tr.Category,
            Status = (TimeTracker.Models.TaskStatus)tr.Status,

            Subtasks = subtaskRows.Select(st => new SubtaskItem
            {
                // SubtaskItem.Id is used only for UI/local editing; DB assigns autoincrement PK.
                Id = st.Id,
                Title = st.Title,
                IsCompleted = st.IsCompleted
            }).ToList(),
            TotalTimeLogged = TimeSpan.FromTicks(tr.TotalTimeLoggedTicks)
        };
    }

    private class TaskRow
    {
        [PrimaryKey]
        public int Id { get; set; }

        public string Title { get; set; } = string.Empty;
        public string Description { get; set; } = string.Empty;

        public int Priority { get; set; }
        public bool IsCompleted { get; set; }
        public long? DueDateTicks { get; set; }
        public long CreatedAtTicks { get; set; }

        public string TagsJson { get; set; } = "[]";

        public long EstimatedDurationTicks { get; set; }
        public long ActualDurationTicks { get; set; }

        public string Category { get; set; } = string.Empty;
        public int Status { get; set; }

        public long TotalTimeLoggedTicks { get; set; }
    }

    private class SubtaskRow
    {
        // Use AUTOINCREMENT primary key to avoid collisions across tasks.
        [PrimaryKey, SQLite.AutoIncrement]
        public int Id { get; set; }

        public int TaskId { get; set; }
        public string Title { get; set; } = string.Empty;
        public bool IsCompleted { get; set; }
    }

    private class TimeEntryRow
    {
        [PrimaryKey]
        public int Id { get; set; }

        public int TaskId { get; set; }
        public string TaskTitle { get; set; } = string.Empty;

        public long DurationTicks { get; set; }
        public long LoggedAtTicks { get; set; }
    }
}

