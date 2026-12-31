package com.shomer.kolh2.nativeui;

import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import java.util.WeakHashMap;

/**
 * TCL Flip 2 adds its own blank android.widget.MenuBar over our softkeys
 * after setContentView. It reports no navigation inset, so immersive flags
 * cannot hide it. Match the established Shomer Phone/Contacts workaround.
 * The exact vendor class/id rule does not hide ordinary Android views.
 */
final class TclMenuBar {
    static final int FEATURE_NO_MENUBAR=15, MENUBAR_ID=0x01020062;
    private static final WeakHashMap<View,Boolean> guarded=new WeakHashMap<>();
    static void beforeContent(Activity a){
        try{a.requestWindowFeature(FEATURE_NO_MENUBAR);}catch(Throwable ignored){}
    }
    static void afterContent(Activity a){
        try{Activity.class.getMethod("removeMenuBar").invoke(a);}catch(Throwable ignored){}
        View decor=a.getWindow().peekDecorView();
        if(decor==null)return;
        hideIn(decor);
        if(guarded.containsKey(decor))return;
        guarded.put(decor,true);
        // One guard per decor, shared across repeated screens and rotations.
        // The observer is owned by the decor; no static strong view/activity reference.
        decor.getViewTreeObserver().addOnGlobalLayoutListener(()->hideIn(decor));
    }
    static boolean isMenuBar(View view){
        for(Class<?> c=view.getClass();c!=null;c=c.getSuperclass())
            if("android.widget.MenuBar".equals(c.getName()))return true;
        return view.getId()==MENUBAR_ID&&view.getClass().getName().contains("MenuBar");
    }
    static void hideIn(View view){
        if(isMenuBar(view)){if(view.getVisibility()!=View.GONE)view.setVisibility(View.GONE);return;}
        if(view instanceof ViewGroup){
            ViewGroup group=(ViewGroup)view;
            for(int i=0;i<group.getChildCount();i++)hideIn(group.getChildAt(i));
        }
    }
}
