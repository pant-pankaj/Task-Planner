package crc64d03425a244440d8e;


public class VirtualScrollHandler_SwipeRefreshListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.swiperefreshlayout.widget.SwipeRefreshLayout.OnRefreshListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onRefresh:()V:GetOnRefreshHandler:AndroidX.SwipeRefreshLayout.Widget.SwipeRefreshLayout+IOnRefreshListenerInvoker, Xamarin.AndroidX.SwipeRefreshLayout\n" +
			"";
		mono.android.Runtime.register ("Nalu.VirtualScrollHandler+SwipeRefreshListener, Nalu.Maui.VirtualScroll", VirtualScrollHandler_SwipeRefreshListener.class, __md_methods);
	}

	public VirtualScrollHandler_SwipeRefreshListener ()
	{
		super ();
		if (getClass () == VirtualScrollHandler_SwipeRefreshListener.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollHandler+SwipeRefreshListener, Nalu.Maui.VirtualScroll", "", this, new java.lang.Object[] {  });
		}
	}

	public void onRefresh ()
	{
		n_onRefresh ();
	}

	private native void n_onRefresh ();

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
