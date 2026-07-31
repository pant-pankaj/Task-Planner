using TimeTracker.Services;

namespace TimeTracker;

public partial class App : Application
{
    private readonly INavigationService _navigationService;
    private readonly TaskService _taskService;

    public App(INavigationService navigationService, TaskService taskService)
    {
        _navigationService = navigationService;
        _taskService = taskService;
        InitializeComponent();

        // Fire-and-forget so splash -> main UI won't freeze.
        _ = _taskService.EnsureInitializedAsync();
    }

    protected override Window CreateWindow(IActivationState? activationState)
        => new(new AppShell(_navigationService));
}

