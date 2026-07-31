using TimeTracker.PageModels;

namespace TimeTracker.Pages;

public partial class TaskEditorPage
{
    public TaskEditorPage(TaskEditorPageModel model)
    {
        BindingContext = model;
        InitializeComponent();
    }
}
