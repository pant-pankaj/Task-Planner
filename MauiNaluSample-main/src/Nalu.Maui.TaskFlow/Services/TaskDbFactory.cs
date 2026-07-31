using SQLite;

namespace TimeTracker.Services;

public sealed class TaskDbFactory

{
    public TaskDb CreateTaskDb()
    {
        // sqlite-net-pcl uses a file path; store in app data.
        var dbPath = Path.Combine(FileSystem.AppDataDirectory, "taskflow.db3");

        var conn = new SQLiteAsyncConnection(dbPath);
        return new TaskDb(conn);
    }
}

