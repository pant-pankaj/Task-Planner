using TimeTracker;
using TimeTracker.PageModels;
using TimeTracker.Pages;
using TimeTracker.PopupModels;
using TimeTracker.Popups;
using TimeTracker.Services;

namespace TimeTracker;

public static class MauiProgram
{
    public static MauiApp CreateMauiApp()
    {
        var builder = MauiApp.CreateBuilder();
        builder
            .UseMauiApp<App>()

            .UseNaluNavigation<App>(nav => nav
                // Pages
                .AddPage<DashboardPageModel, DashboardPage>()
                .AddPage<TaskListPageModel, TaskListPage>()
                .AddPage<TaskEditorPageModel, TaskEditorPage>()
                .AddPage<TimeLogPageModel, TimeLogPage>()
                .AddPage<SettingsPageModel, SettingsPage>()
                // Popups
                .AddPage<DiscardChangesPopupModel, DiscardChangesPopup>())
            .UseNaluLayouts()
            .UseNaluControls()
            .UseNaluVirtualScroll()
            .UseNaluTabBar()
            .ConfigureFonts(fonts =>
            {
                fonts.AddFont("OpenSans-Regular.ttf", "OpenSansRegular");
                fonts.AddFont("OpenSans-Semibold.ttf", "OpenSansSemibold");
                fonts.AddFont("MaterialIcons-Filled.ttf", "MaterialFilled");
                fonts.AddFont("MaterialIcons-Round.otf", "MaterialRound");
                fonts.AddFont("MaterialIcons-Outlined.otf", "MaterialOutlined");
            });

        builder.Services.AddSingleton<TaskService>();
        builder.Services.AddSingleton<TaskDbFactory>();
        builder.Services.AddSingleton<TaskPersistenceService>();


        Microsoft.Maui.Handlers.TimePickerHandler.Mapper.AppendToMapping("BorderlessTimePicker", (handler, view) =>
        {
#if ANDROID
        // Removes the underline tint on Android
        handler.PlatformView.BackgroundTintList = Android.Content.Res.ColorStateList.ValueOf(Android.Graphics.Color.Transparent);
#elif WINDOWS
        // Removes the default border thickness on Windows
        handler.PlatformView.BorderThickness = new Microsoft.UI.Xaml.Thickness(0);
#endif
        });
        Microsoft.Maui.Handlers.DatePickerHandler.Mapper.AppendToMapping("BorderlessDatePicker", (handler, view) =>
        {
#if ANDROID
        handler.PlatformView.BackgroundTintList = Android.Content.Res.ColorStateList.ValueOf(Android.Graphics.Color.Transparent);
#elif WINDOWS
        handler.PlatformView.BorderThickness = new Microsoft.UI.Xaml.Thickness(0);
#endif
        });

        // 2. Entry Handler
        Microsoft.Maui.Handlers.EntryHandler.Mapper.AppendToMapping("BorderlessEntry", (handler, view) =>
        {
#if ANDROID
        handler.PlatformView.BackgroundTintList = Android.Content.Res.ColorStateList.ValueOf(Android.Graphics.Color.Transparent);
#elif IOS || MACCATALYST
        handler.PlatformView.BorderStyle = UIKit.UITextBorderStyle.None;
#elif WINDOWS
        handler.PlatformView.BorderThickness = new Microsoft.UI.Xaml.Thickness(0);
#endif
        });

        // 3. Editor Handler
        Microsoft.Maui.Handlers.EditorHandler.Mapper.AppendToMapping("BorderlessEditor", (handler, view) =>
        {
#if ANDROID
        // Editor background tint requires getting the background drawable or setting it to transparent
        handler.PlatformView.BackgroundTintList = Android.Content.Res.ColorStateList.ValueOf(Android.Graphics.Color.Transparent);
#elif IOS || MACCATALYST
        // iOS Editor uses UITextView which doesn't have BorderStyle property, we remove background styling decorations
        handler.PlatformView.Layer.BorderWidth = 0;
#elif WINDOWS
        handler.PlatformView.BorderThickness = new Microsoft.UI.Xaml.Thickness(0);
#endif
        });

        return builder.Build();
    }
}
