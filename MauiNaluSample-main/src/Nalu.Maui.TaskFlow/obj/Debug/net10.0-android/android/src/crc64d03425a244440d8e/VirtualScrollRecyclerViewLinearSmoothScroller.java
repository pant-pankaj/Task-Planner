package crc64d03425a244440d8e;


public class VirtualScrollRecyclerViewLinearSmoothScroller
	extends androidx.recyclerview.widget.LinearSmoothScroller
	implements
		mono.android.IGCUserPeer
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_getVerticalSnapPreference:()I:GetGetVerticalSnapPreferenceHandler\n" +
			"n_getHorizontalSnapPreference:()I:GetGetHorizontalSnapPreferenceHandler\n" +
			"";
		mono.android.Runtime.register ("Nalu.VirtualScrollRecyclerViewLinearSmoothScroller, Nalu.Maui.VirtualScroll", VirtualScrollRecyclerViewLinearSmoothScroller.class, __md_methods);
	}

	public VirtualScrollRecyclerViewLinearSmoothScroller (android.content.Context p0)
	{
		super (p0);
		if (getClass () == VirtualScrollRecyclerViewLinearSmoothScroller.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerViewLinearSmoothScroller, Nalu.Maui.VirtualScroll", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public int getVerticalSnapPreference ()
	{
		return n_getVerticalSnapPreference ();
	}

	private native int n_getVerticalSnapPreference ();

	public int getHorizontalSnapPreference ()
	{
		return n_getHorizontalSnapPreference ();
	}

	private native int n_getHorizontalSnapPreference ();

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
