using System;
using System.Collections.Generic;
using Microsoft.Maui.Controls;
using Microsoft.Maui.Graphics;

namespace TimeTracker.Controls;

public partial class DashboardDonutPieChart : ContentView
{
    private IDrawable _drawable = null!;

    public DashboardDonutPieChart()
    {
        InitializeComponent();
        _drawable = new DonutDrawable(this);
        Graphics.Drawable = _drawable;
        Graphics.Invalidate();
        //CenterLabel.Text = "0%";
        Redraw();
    }

    public static readonly BindableProperty CompletedRatioProperty = BindableProperty.Create(
        nameof(CompletedRatio), typeof(double), typeof(DashboardDonutPieChart), 0d, 
        propertyChanged: (b, o, n) => ((DashboardDonutPieChart)b).Redraw());

    public double CompletedRatio
    {
        get => (double)GetValue(CompletedRatioProperty);
        set => SetValue(CompletedRatioProperty, value);
    }

    public static readonly BindableProperty OverdueRatioProperty = BindableProperty.Create(
        nameof(OverdueRatio), typeof(double), typeof(DashboardDonutPieChart), 0d, 
        propertyChanged: (b, o, n) => ((DashboardDonutPieChart)b).Redraw());

    public double OverdueRatio
    {
        get => (double)GetValue(OverdueRatioProperty);
        set => SetValue(OverdueRatioProperty, value);
    }

    public static readonly BindableProperty DueSoonRatioProperty = BindableProperty.Create(
        nameof(DueSoonRatio), typeof(double), typeof(DashboardDonutPieChart), 0d, 
        propertyChanged: (b, o, n) => ((DashboardDonutPieChart)b).Redraw());

    public double DueSoonRatio
    {
        get => (double)GetValue(DueSoonRatioProperty);
        set => SetValue(DueSoonRatioProperty, value);
    }

    public static readonly BindableProperty HighPriorityRatioProperty = BindableProperty.Create(
        nameof(HighPriorityRatio), typeof(double), typeof(DashboardDonutPieChart), 0d, 
        propertyChanged: (b, o, n) => ((DashboardDonutPieChart)b).Redraw());

    public double HighPriorityRatio
    {
        get => (double)GetValue(HighPriorityRatioProperty);
        set => SetValue(HighPriorityRatioProperty, value);
    }

    public static readonly BindableProperty RemainingRatioProperty = BindableProperty.Create(
        nameof(RemainingRatio), typeof(double), typeof(DashboardDonutPieChart), 0d, 
        propertyChanged: (b, o, n) => ((DashboardDonutPieChart)b).Redraw());

    public double RemainingRatio
    {
        get => (double)GetValue(RemainingRatioProperty);
        set => SetValue(RemainingRatioProperty, value);
    }

   private void Redraw()
{
    var percentage = Math.Clamp(CompletedRatio, 0, 1) * 100;

    //CenterLabel.Text = $"{percentage:0}%";

    Graphics?.Invalidate();
}

    private sealed class DonutDrawable : IDrawable
    {
        private readonly DashboardDonutPieChart _owner;

        public DonutDrawable(DashboardDonutPieChart owner)
        {
            _owner = owner;
        }

  public void Draw(ICanvas canvas, RectF dirtyRect)
{

    
    var segments = new[]
    {
        (Value: _owner.CompletedRatio, Color: Color.FromArgb("#00B894")), // Green
        (Value: _owner.OverdueRatio, Color: Color.FromArgb("#E17055")),   // Red
        (Value: _owner.DueSoonRatio, Color: Color.FromArgb("#0984E3")),   // Blue
        (Value: _owner.HighPriorityRatio, Color: Color.FromArgb("#FDCB6E")), // Yellow
        (Value: _owner.RemainingRatio, Color: Color.FromArgb("#E8E8E8"))  // Gray
    };

    double total = segments.Sum(x => x.Value);

    // Draw empty state only when there is nothing to show.
    // If all segment ratios are 0, total will be 0.
    if (total <= 0)
    {
        DrawEmptyState(canvas, dirtyRect);
        return;
    }

    if (float.IsNaN(dirtyRect.Width) || float.IsNaN(dirtyRect.Height) || dirtyRect.Width <= 0 || dirtyRect.Height <= 0)
        return;

    float size = Math.Min(dirtyRect.Width, dirtyRect.Height);

    float stroke = size * 0.18f;

    float radius = (size - stroke) / 2f;

    float centerX = dirtyRect.Center.X;
    float centerY = dirtyRect.Center.Y;

    // Draw background ring
    canvas.StrokeColor = Color.FromArgb("#1a1919");
    canvas.StrokeSize = stroke;
    canvas.StrokeLineCap = LineCap.Round;

    var backgroundPath = new PathF();

    backgroundPath.AddArc(
        centerX - radius,
        centerY - radius,
        radius * 2,
        radius * 2,
        0,
        360,
        true);

    canvas.DrawPath(backgroundPath);

    // If all segments are zero, we still draw the background ring (empty state).




var visibleSegments = segments.Count(x => x.Value > 0);

float gapAngle = 2f;

float totalGap = gapAngle * visibleSegments;
float drawableDegrees = 360f - totalGap;

float startAngle = 0.001f;

foreach (var segment in segments)
{
    if (segment.Value <= 0)
        continue;

    float sweep =
        (float)((segment.Value / total) * drawableDegrees);

    canvas.StrokeColor = segment.Color;
    canvas.StrokeSize = stroke;
    canvas.StrokeLineCap = LineCap.Round;

    var path = new PathF();

    path.AddArc(
        centerX - radius,
        centerY - radius,
        radius * 2,
        radius * 2,
        startAngle,
        startAngle + sweep,
        false);

    canvas.DrawPath(path);

    startAngle += sweep + gapAngle;
}

    
}
  private void DrawEmptyState(ICanvas canvas, RectF dirtyRect)
{
    float size = Math.Min(dirtyRect.Width, dirtyRect.Height);

    float stroke = size * 0.18f;

    float radius = (size - stroke) / 2f;

    float centerX = dirtyRect.Center.X;
    float centerY = dirtyRect.Center.Y;

    canvas.StrokeColor = Colors.Red;
    canvas.StrokeSize = stroke;
    canvas.StrokeLineCap = LineCap.Round;

    var path = new PathF();

    path.AddArc(
        centerX - radius,
        centerY - radius,
        radius * 2,
        radius * 2,
        0,
        360,
        false);

    canvas.DrawPath(path);

    //_owner.CenterLabel.Text = "0%";
} }
}
