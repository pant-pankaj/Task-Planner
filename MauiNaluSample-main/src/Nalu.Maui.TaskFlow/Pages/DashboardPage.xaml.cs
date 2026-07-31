using TimeTracker.PageModels;

namespace TimeTracker.Pages;

public partial class DashboardPage
{
    public DashboardPage(DashboardPageModel model)
    {
        BindingContext = model;
        InitializeComponent();
    }
}


