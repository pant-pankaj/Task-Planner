
using System.Globalization;


namespace TimeTracker.Models;

public class IndexToColorConverter : IValueConverter
{
    public Color SelectedColor { get; set; }
    public Color UnselectedColor { get; set; }

    public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
    {
        if (value is int currentIndex && parameter is string targetIndexStr && int.TryParse(targetIndexStr, out int targetIndex))
        {
            return currentIndex == targetIndex ? SelectedColor : UnselectedColor;
        }
        return UnselectedColor;
    }

    public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture) => throw new NotImplementedException();
}