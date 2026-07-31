using CommunityToolkit.Mvvm.ComponentModel;

namespace TimeTracker.Models;

public partial class SubtaskItem : ObservableObject
{
    public int Id { get; set; }

    public string Title { get; set; } = string.Empty;

    [ObservableProperty]
    private bool _isCompleted;
}
