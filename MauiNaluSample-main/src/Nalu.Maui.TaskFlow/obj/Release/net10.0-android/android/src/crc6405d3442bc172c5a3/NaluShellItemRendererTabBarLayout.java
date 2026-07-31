package crc6405d3442bc172c5a3;


public class NaluShellItemRendererTabBarLayout
	extends android.widget.FrameLayout
	implements
		mono.android.IGCUserPeer
{

	public NaluShellItemRendererTabBarLayout (android.content.Context p0, android.util.AttributeSet p1, int p2, int p3)
	{
		super (p0, p1, p2, p3);
		if (getClass () == NaluShellItemRendererTabBarLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererTabBarLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2, p3 });
		}
	}

	public NaluShellItemRendererTabBarLayout (android.content.Context p0, android.util.AttributeSet p1, int p2)
	{
		super (p0, p1, p2);
		if (getClass () == NaluShellItemRendererTabBarLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererTabBarLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2 });
		}
	}

	public NaluShellItemRendererTabBarLayout (android.content.Context p0, android.util.AttributeSet p1)
	{
		super (p0, p1);
		if (getClass () == NaluShellItemRendererTabBarLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererTabBarLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android", this, new java.lang.Object[] { p0, p1 });
		}
	}

	public NaluShellItemRendererTabBarLayout (android.content.Context p0)
	{
		super (p0);
		if (getClass () == NaluShellItemRendererTabBarLayout.class) {
			mono.android.TypeManager.Activate ("Nalu.NaluShellItemRendererTabBarLayout, Nalu.Maui.Navigation", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public void onMeasure (int p0, int p1)
	{
		n_onMeasure (p0, p1);
	}

	private native void n_onMeasure (int p0, int p1);

	public void onLayout (boolean p0, int p1, int p2, int p3, int p4)
	{
		n_onLayout (p0, p1, p2, p3, p4);
	}

	private native void n_onLayout (boolean p0, int p1, int p2, int p3, int p4);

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
