global using Nalu;
using System.Collections.ObjectModel;
using System.Threading;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using TimeTracker.Models;
using TimeTracker.Services;
using Microsoft.Maui.ApplicationModel;


namespace TimeTracker.PageModels;

public partial class TimeLogPageModel : ObservableObject, IAppearingAware
{
    private readonly TaskService _taskService;

    private CancellationTokenSource? _playPauseCts;

    [ObservableProperty]
    private bool _isRunning;

    
    
    private string _playPauseText = "\ue038";

    //public bool IsRunning
    //{
    //    get => _isRunning;
    //    set => SetProperty(ref _isRunning, value);
    //}

    public string PlayPauseText
    {
        get => _playPauseText;
        set => SetProperty(ref _playPauseText, value);
    }

    private TimeSpan selectedDuration = TimeSpan.FromSeconds(00);

    public TimeSpan SelectedDuration
    {
        get { return selectedDuration; }
        set { selectedDuration = value; OnPropertyChanged(nameof(SelectedDuration)); }
    }


    [ObservableProperty]
    private ObservableCollection<TaskItem> _availableTasks = [];


    [ObservableProperty]
    private TaskItem? _selectedTask;

    //[ObservableProperty]
    //private TimeSpan _selectedDuration = TimeSpan.FromMinutes(30);

    [ObservableProperty]
    private ObservableCollection<TimeEntry> _recentEntries = [];


    [ObservableProperty]
    private bool _showSummary;

    private static readonly TimeSpan MaxDuration = TimeSpan.FromHours(8);
    private static readonly TimeSpan Tick = TimeSpan.FromSeconds(1);

    public TimeLogPageModel(TaskService taskService)
    {
        _taskService = taskService;
        LoadData();
    }


    public ValueTask OnAppearingAsync()
    {
        LoadData();
        return ValueTask.CompletedTask;
    }

    private void LoadData()
    {
        var tasks = _taskService.GetAllTasks().Where(t => !t.IsCompleted).Take(50).ToList();
        AvailableTasks = new ObservableCollection<TaskItem>(tasks);

        if (SelectedTask is null || !AvailableTasks.Any(t => t.Id == SelectedTask.Id))
        {
            SelectedTask = AvailableTasks.FirstOrDefault();

            // Reset duration when switching tasks after reload so the wheel always reflects current UI state.
            SelectedDuration = TimeSpan.FromSeconds(00);
        }



        LoadRecentEntries();

    }

    private void LoadRecentEntries()
    {
        var entries = _taskService.GetRecentTimeEntries(15);
        RecentEntries = new ObservableCollection<TimeEntry>(entries);
    }

    [RelayCommand]
    private void LogTime()
    {
        if (SelectedTask is null || SelectedDuration <= TimeSpan.Zero) return;

        // Logging time should stop the auto-increment to avoid double-applying time.
        StopAutoIncrement();
        IsRunning = false;
        PlayPauseText = "\ue038";


        MainThread.BeginInvokeOnMainThread(() =>
        {
            _taskService.AddTimeEntry(SelectedTask.Id, SelectedDuration);
        });

        
        LoadRecentEntries();
        SelectedDuration = TimeSpan.FromSeconds(00);

    }

    [RelayCommand]
    private void TogglePlayPause()
    {
        PlayPauseText = "\ue035";
        if (_isRunning)
        {
            StopAutoIncrement();
            IsRunning = false;
            PlayPauseText = "\ue038";
            return;
        }


        if (SelectedTask is null) return;
        if (SelectedDuration <= TimeSpan.Zero) SelectedDuration = TimeSpan.FromSeconds(00);

        // Avoid starting multiple loops.
        StopAutoIncrement();

        _isRunning = true;
        PlayPauseText = "\ue035";

        _playPauseCts = new CancellationTokenSource();
        _ = RunAutoIncrementAsync(_playPauseCts.Token);

    }


    private async Task RunAutoIncrementAsync(CancellationToken token)
    {
        try
        {
            while (!token.IsCancellationRequested)
            {
                await Task.Delay(Tick, token);

                // Capture the current value safely
                TimeSpan currentDuration = SelectedDuration;

                if (currentDuration >= MaxDuration)
                {
                    StopAutoIncrement();
                    MainThread.BeginInvokeOnMainThread(() =>
                    {
                        IsRunning = false; // Use the property setter to trigger UI notifications!
                        PlayPauseText = "\ue038";
                    });
                    return;
                }

                // Perform calculations on the background worker
                var next = currentDuration.Add(Tick);
                if (next > MaxDuration) next = MaxDuration;

                //Vgy7<>n(m) Push the clean update to the UI
                MainThread.BeginInvokeOnMainThread(() =>
                {
                    SelectedDuration = next;
                });
            }
        }
        catch (Exception ex)
        {
            // expected on pause
        }
    }

    private void StopAutoIncrement()
    {
        if (_playPauseCts is null) return;

        try
        {
            _playPauseCts.Cancel();
        }
        catch
        {
            // ignore
        }
        finally
        {
            _playPauseCts.Dispose();
            _playPauseCts = null;
        }
    }

    [RelayCommand]
    private void SetView(string view)

    {
        ShowSummary = view == "summary";
    }
}

