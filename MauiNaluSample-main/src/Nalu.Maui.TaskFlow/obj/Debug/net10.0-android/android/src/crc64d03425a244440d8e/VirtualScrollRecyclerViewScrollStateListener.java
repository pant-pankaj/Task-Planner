package crc64d03425a244440d8e;


public class VirtualScrollRecyclerViewScrollStateListener
	extends androidx.recyclerview.widget.RecyclerView.OnScrollListener
	implements
		mono.android.IGCUserPeer
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onScrollStateChanged:(Landroidx/recyclerview/widget/RecyclerView;I)V:GetOnScrollStateChanged_Landroidx_recyclerview_widget_RecyclerView_IHandler\n" +
			"";
		mono.android.Runtime.register ("Nalu.VirtualScrollRecyclerViewScrollStateListener, Nalu.Maui.VirtualScroll", VirtualScrollRecyclerViewScrollStateListener.class, __md_methods);
	}

	public VirtualScrollRecyclerViewScrollStateListener ()
	{
		super ();
		if (getClass () == VirtualScrollRecyclerViewScrollStateListener.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollRecyclerViewScrollStateListener, Nalu.Maui.VirtualScroll", "", this, new java.lang.Object[] {  });
		}
	}

	public void onScrollStateChanged (androidx.recyclerview.widget.RecyclerView p0, int p1)
	{
		n_onScrollStateChanged (p0, p1);
	}

	private native void n_onScrollStateChanged (androidx.recyclerview.widget.RecyclerView p0, int p1);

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
