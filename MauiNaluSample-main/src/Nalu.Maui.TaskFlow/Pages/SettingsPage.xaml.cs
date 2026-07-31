using System.Globalization;
using TimeTracker.Models;
using TimeTracker.PageModels;

namespace TimeTracker.Pages;

public partial class SettingsPage
{
    private const string Website =
        "https://timetracker.danilagifts.shop/";

    private const string Support =
        "https://timetracker.danilagifts.shop/support";
    private const string Privacy =
        "https://timetracker.danilagifts.shop/privacy";
    public SettingsPage(SettingsPageModel model)
    {
        BindingContext = model;
        InitializeComponent();
    }

    private async void OnOpenWebsite(object sender, EventArgs e)
    {
        await Browser.Default.OpenAsync(
            Website,
            BrowserLaunchMode.SystemPreferred);
    }

    private async void OnOpenSupport(object sender, EventArgs e)
    {
        await Browser.Default.OpenAsync(
            Support,
            BrowserLaunchMode.SystemPreferred);
    }

    private async void OnOpenPrivacy(object sender, EventArgs e)
    {
        await Browser.Default.OpenAsync(
          Privacy,
          BrowserLaunchMode.SystemPreferred);
    }
}

public class BoolToChipOpacityConverter : IValueConverter
{
    public object Convert(object? value, Type targetType, object? parameter, CultureInfo culture)
        => value is true ? 1.0 : 0.45;

    public object ConvertBack(object? value, Type targetType, object? parameter, CultureInfo culture)
        => throw new NotSupportedException();
}

public class TagMatchModeToOpacityConverter : IValueConverter
{
    public object Convert(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        if (value is not TagMatchMode current || parameter is null)
            return 0.45;

        return current == (TagMatchMode)parameter ? 1.0 : 0.45;
    }

    public object ConvertBack(object? value, Type targetType, object? parameter, CultureInfo culture)
        => throw new NotSupportedException();
}
