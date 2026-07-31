package crc6405d3442bc172c5a3;


public class NaluShellItemRendererNavigationLayout
	extends android.widget.FrameLayout
	implements
		mono.android.IGCUserPeer,
		androidx.core.view.OnApplyWindowInsetsListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onApplyWindowInsets:(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;:GetOnApplyWindowInsets_Landroid_view_View_Landroidx_core_view_WindowInsetsCompat_Handler:AndroidX.Core.View.IOnApplyWindowInsetsListenerInvoker, Xamarin.AndroidX.Core\n" +
			"";
		mono.android.Runtime.register ("Nalu.NaluShellItemRendererNavigationLayout, Nalu.Maui.Navigation", NaluShellItemRendererNavigationLayout.class, __md_methods);
	}

	public NaluShellItemRendererNavigationLayout (android.content.Context p0, android.util.AttributeSet p1, int p2, int p3)
	{
		super (p0, p1, p2, p3);
		if (getClass () == NaluShellItemRendererNavigationLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2, p3 });
		}
	}

	public NaluShellItemRendererNavigationLayout (android.content.Context p0, android.util.AttributeSet p1, int p2)
	{
		super (p0, p1, p2);
		if (getClass () == NaluShellItemRendererNavigationLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2 });
		}
	}

	public NaluShellItemRendererNavigationLayout (android.content.Context p0, android.util.AttributeSet p1)
	{
		super (p0, p1);
		if (getClass () == NaluShellItemRendererNavigationLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android", this, new java.lang.Object[] { p0, p1 });
		}
	}

	public NaluShellItemRendererNavigationLayout (android.content.Context p0)
	{
		super (p0);
		if (getClass () == NaluShellItemRendererNavigationLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public androidx.core.view.WindowInsetsCompat onApplyWindowInsets (android.view.View p0, androidx.core.view.WindowInsetsCompat p1)
	{
		return n_onApplyWindowInsets (p0, p1);
	}

	private native androidx.core.view.WindowInsetsCompat n_onApplyWindowInsets (android.view.View p0, androidx.core.view.WindowInsetsCompat p1);

	private java.util.ArrayList refList;
	public void monodroidAddReference (java.lang.Object obj)
	{
		if (refList == null)
			refList = new java.util.ArrayList ();
		refList.add (obj);
	}

	public void monodroidClearReferences ()
	{
		if (refList != null)
			refList.clear ();
	}
}
