using System;
using Microsoft.Maui.Controls;
using Microsoft.Maui.Graphics;

namespace TimeTracker.Controls;

public partial class RadialProgressPie : ContentView
{
    public RadialProgressPie()
    {
        InitializeComponent();
        Drawable = new ProgressDrawable(this);
        UpdateLabel();
    }

    public static readonly BindableProperty ProgressProperty = BindableProperty.Create(
        nameof(Progress),
        typeof(double),
        typeof(RadialProgressPie),
        0d,
        propertyChanged: (b, o, n) => ((RadialProgressPie)b).OnProgressChanged());

    /// <summary>0..1</summary>
    public double Progress
    {
        get => (double)GetValue(ProgressProperty);
        set => SetValue(ProgressProperty, value);
    }

    public static readonly BindableProperty PrimaryColorProperty = BindableProperty.Create(
        nameof(PrimaryColor),
        typeof(Color),
        typeof(RadialProgressPie),
        Colors.Lime,
        propertyChanged: (b, o, n) => ((RadialProgressPie)b).InvalidateDrawable());

    public Color PrimaryColor
    {
        get => (Color)GetValue(PrimaryColorProperty);
        set => SetValue(PrimaryColorProperty, value);
    }

    public static readonly BindableProperty TrackColorProperty = BindableProperty.Create(
        nameof(TrackColor),
        typeof(Color),
        typeof(RadialProgressPie),
        Colors.LightGray,
        propertyChanged: (b, o, n) => ((RadialProgressPie)b).InvalidateDrawable());

    public Color TrackColor
    {
        get => (Color)GetValue(TrackColorProperty);
        set => SetValue(TrackColorProperty, value);
    }

    // Used by XAML binding
    public IDrawable Drawable { get; private set; }

    private void OnProgressChanged()
    {
        UpdateLabel();
        InvalidateDrawable();
    }

    private void UpdateLabel()
    {
        var p = Math.Clamp(Progress, 0, 1);
       // CenterLabel.Text = $"{p * 100:0}%";
    }

    private void InvalidateDrawable()
    {
        Drawable = new ProgressDrawable(this);

        // Ensure the GraphicsView is actually using the updated drawable.
        // (Otherwise the label updates but the arc never redraws.)
        if (Graphics is not null)
        {
            Graphics.Drawable = Drawable;
            Graphics.Invalidate();
        }
    }


    private sealed class ProgressDrawable : IDrawable
    {
        private readonly RadialProgressPie _owner;

        public ProgressDrawable(RadialProgressPie owner)
        {
            _owner = owner;
        }

        public void Draw(ICanvas canvas, RectF dirtyRect)
        {
            var p = Math.Clamp(_owner.Progress, 0, 1);

            var size = Math.Min(dirtyRect.Width, dirtyRect.Height);
            if (size <= 0) return;

            var strokeWidth = size * 0.10f;
            var radius = (size / 2f) - strokeWidth / 2f;
            var center = new PointF(dirtyRect.Center.X, dirtyRect.Center.Y);

            // Track (full circle)
            canvas.StrokeColor = _owner.TrackColor;
            canvas.StrokeSize = strokeWidth;
            canvas.DrawCircle(center, radius);

            // Progress arc
            var startAngle = -90f;
            var sweepAngle = 360f * (float)p;

            if (sweepAngle <= 0.0001f) return;

            canvas.StrokeColor = _owner.PrimaryColor;
            canvas.StrokeSize = strokeWidth;

            var path = new PathF();
            var clockwise = sweepAngle >= 0;
            path.AddArc(center.X - radius, center.Y - radius, radius * 2, radius * 2, startAngle, sweepAngle, clockwise);
            canvas.DrawPath(path);
        }
    }
}

