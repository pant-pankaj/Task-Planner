package crc64d03425a244440d8e;


public class VirtualScrollRecyclerViewScrollHelper
	extends androidx.recyclerview.widget.RecyclerView.OnScrollListener
	implements
		mono.android.IGCUserPeer
{

	public VirtualScrollRecyclerViewScrollHelper ()
	{
		super ();
		if (getClass () == VirtualScrollRecyclerViewScrollHelper.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerViewScrollHelper, Nalu.Maui.VirtualScroll", "", this, new java.lang.Object[] {  });
		}
	}

	public VirtualScrollRecyclerViewScrollHelper (androidx.recyclerview.widget.RecyclerView p0)
	{
		super ();
		if (getClass () == VirtualScrollRecyclerViewScrollHelper.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerViewScrollHelper, Nalu.Maui.VirtualScroll", "AndroidX.RecyclerView.Widget.RecyclerView, Xamarin.AndroidX.RecyclerView", this, new java.lang.Object[] { p0 });
		}
	}

	public void onScrolled (androidx.recyclerview.widget.RecyclerView p0, int p1, int p2)
	{
		n_onScrolled (p0, p1, p2);
	}

	private native void n_onScrolled (androidx.recyclerview.widget.RecyclerView p0, int p1, int p2);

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
