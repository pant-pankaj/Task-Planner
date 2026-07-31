package crc64f7c8d06f68a02d49;


public class SoftKeyboardManager_SoftKeyboardAdjustModeFocusListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.view.ViewTreeObserver.OnGlobalFocusChangeListener
{
/** @hide */
	public static final String __md_methods;
	static {
		__md_methods = 
			"n_onGlobalFocusChanged:(Landroid/view/View;Landroid/view/View;)V:GetOnGlobalFocusChanged_Landroid_view_View_Landroid_view_View_Handler:Android.Views.ViewTreeObserver+IOnGlobalFocusChangeListenerInvoker, Mono.Android, Version=0.0.0.0, Culture=neutral, PublicKeyToken=null\n" +
			"";
		mono.android.Runtime.register ("Nalu.SoftKeyboardManager+SoftKeyboardAdjustModeFocusListener, Nalu.Maui.Core", SoftKeyboardManager_SoftKeyboardAdjustModeFocusListener.class, __md_methods);
	}

	public SoftKeyboardManager_SoftKeyboardAdjustModeFocusListener ()
	{
		super ();
		if (getClass () == SoftKeyboardManager_SoftKeyboardAdjustModeFocusListener.class) {
			mono.android.TypeManager.Activate ("Nalu.SoftKeyboardManager+SoftKeyboardAdjustModeFocusListener, Nalu.Maui.Core", "", this, new java.lang.Object[] {  });
		}
	}

	public void onGlobalFocusChanged (android.view.View p0, android.view.View p1)
	{
		n_onGlobalFocusChanged (p0, p1);
	}

	private native void n_onGlobalFocusChanged (android.view.View p0, android.view.View p1);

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
