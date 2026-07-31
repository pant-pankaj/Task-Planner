package crc64d03425a244440d8e;


public class VirtualScrollRecyclerView
	extends androidx.recyclerview.widget.RecyclerView
	implements
		mono.android.IGCUserPeer,
		androidx.core.view.OnApplyWindowInsetsListener
{

	public VirtualScrollRecyclerView (android.content.Context p0)
	{
		super (p0);
		if (getClass () == VirtualScrollRecyclerView.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerView, Nalu.Maui.VirtualScroll", "Android.Content.Context, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public VirtualScrollRecyclerView (android.content.Context p0, android.util.AttributeSet p1)
	{
		super (p0, p1);
		if (getClass () == VirtualScrollRecyclerView.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerView, Nalu.Maui.VirtualScroll", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android", this, new java.lang.Object[] { p0, p1 });
		}
	}

	public VirtualScrollRecyclerView (android.content.Context p0, android.util.AttributeSet p1, int p2)
	{
		super (p0, p1, p2);
		if (getClass () == VirtualScrollRecyclerView.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerView, Nalu.Maui.VirtualScroll", "Android.Content.Context, Mono.Android:Android.Util.IAttributeSet, Mono.Android:System.Int32, System.Private.CoreLib", this, new java.lang.Object[] { p0, p1, p2 });
		}
	}

	public void onLayout (boolean p0, int p1, int p2, int p3, int p4)
	{
		n_onLayout (p0, p1, p2, p3, p4);
	}

	private native void n_onLayout (boolean p0, int p1, int p2, int p3, int p4);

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
