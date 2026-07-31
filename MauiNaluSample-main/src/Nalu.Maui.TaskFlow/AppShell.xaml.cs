using TimeTracker.Pages;

namespace TimeTracker;

public partial class AppShell : NaluShell
{
    public AppShell(INavigationService navigationService)
: base(navigationService, typeof(DashboardPage))
    {
        InitializeComponent();
    }
}


