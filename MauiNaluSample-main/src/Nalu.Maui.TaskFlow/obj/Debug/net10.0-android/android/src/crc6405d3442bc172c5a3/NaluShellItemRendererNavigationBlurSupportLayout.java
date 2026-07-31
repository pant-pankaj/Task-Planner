package crc6405d3442bc172c5a3;


public class NaluShellItemRendererNavigationBlurSupportLayout
	extends crc6405d3442bc172c5a3.NaluShellItemRendererNavigationLayout
	implements
		mono.android.IGCUserPeer
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_dispatchDraw:(Landroid/graphics/Canvas;)V:GetDispatchDraw_Landroid_graphics_Canvas_Handler\n" +
			"";
		mono.android.Runtime.register ("Nalu.NaluShellItemRendererNavigationBlurSupportLayout, Nalu.Maui.Navigation", NaluShellItemRendererNavigationBlurSupportLayout.class, __md_methods);
	}

	public NaluShellItemRendererNavigationBlurSupportLayout (android.content.Context p0, android.util.AttributeSet p1, int p2, int p3)
	{
		super (p0, p1, p2, p3);
		if (getClass () == NaluShellItemRendererNavigationBlurSupportLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationBlurSupportLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2, p3 });
		}
	}

	public NaluShellItemRendererNavigationBlurSupportLayout (android.content.Context p0, android.util.AttributeSet p1, int p2)
	{
		super (p0, p1, p2);
		if (getClass () == NaluShellItemRendererNavigationBlurSupportLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationBlurSupportLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2 });
		}
	}

	public NaluShellItemRendererNavigationBlurSupportLayout (android.content.Context p0, android.util.AttributeSet p1)
	{
		super (p0, p1);
		if (getClass () == NaluShellItemRendererNavigationBlurSupportLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationBlurSupportLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android", this, new java.lang.Object[] { p0, p1 });
		}
	}

	public NaluShellItemRendererNavigationBlurSupportLayout (android.content.Context p0)
	{
		super (p0);
		if (getClass () == NaluShellItemRendererNavigationBlurSupportLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererNavigationBlurSupportLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public void dispatchDraw (android.graphics.Canvas p0)
	{
		n_dispatchDraw (p0);
	}

	private native void n_dispatchDraw (android.graphics.Canvas p0);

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
