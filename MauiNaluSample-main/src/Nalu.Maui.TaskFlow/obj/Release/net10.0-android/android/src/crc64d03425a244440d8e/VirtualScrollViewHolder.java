package crc64d03425a244440d8e;


public class VirtualScrollViewHolder
	extends androidx.recyclerview.widget.RecyclerView.ViewHolder
	implements
		mono.android.IGCUserPeer
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"";
		mono.android.Runtime.register ("Nalu.VirtualScrollViewHolder, Nalu.Maui.VirtualScroll", VirtualScrollViewHolder.class, __md_methods);
	}

	public VirtualScrollViewHolder (android.view.View p0)
	{
		super (p0);
		if (getClass () == VirtualScrollViewHolder.class) {
			mono.android.TypeManager.Activate ("Nalu.VirtualScrollViewHolder, Nalu.Maui.VirtualScroll", "Android.Views.View, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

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
