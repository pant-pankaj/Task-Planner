using TimeTracker.PopupModels;

namespace TimeTracker.Popups;

public partial class DiscardChangesPopup
{
    public DiscardChangesPopup(DiscardChangesPopupModel model)
    {
        BindingContext = model;
        InitializeComponent();
    }
}
