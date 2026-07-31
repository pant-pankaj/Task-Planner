package crc64d03425a244440d8e;


public class AnimatorIsRunningListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		androidx.recyclerview.widget.RecyclerView.ItemAnimator.ItemAnimatorFinishedListener
{

	public AnimatorIsRunningListener ()
	{
		super ();
		if (getClass () == AnimatorIsRunningListener.class) {
			mono.android.TypeManager.Activate ("Nalu.AnimatorIsRunningListener, Nalu.Maui.VirtualScroll", "", this, new java.lang.Object[] {  });
		}
	}

	public void onAnimationsFinished ()
	{
		n_onAnimationsFinished ();
	}

	private native void n_onAnimationsFinished ();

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
