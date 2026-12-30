package com.shomer.kolh.nativeui;
import android.content.*;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.*;
import android.view.*;
import android.widget.*;

final class Look {
 final Context context; final boolean dark; final int page,card,bar,text,secondary,accent,focus,focusText;
 Look(Context c){context=c;int mode=c.getSharedPreferences("ShomerNative",0).getInt("theme",0);
  dark=mode==2||(mode==0&&(c.getResources().getConfiguration().uiMode&Configuration.UI_MODE_NIGHT_MASK)==Configuration.UI_MODE_NIGHT_YES);
  page=dark?0xff0b0e13:0xffe2ecf7;card=dark?0xff161b22:0xfff1f7fd;bar=dark?0xff161b22:0xffcfdff0;text=dark?0xfff2f4f7:0xff14202e;
  secondary=dark?0xffaab5c4:0xff4c5b70;accent=dark?0xff3d8bff:0xff1b57b0;focus=dark?0xff1e2a3c:0xffa9cbf1;focusText=dark?Color.WHITE:0xff0a2540;
 }
 int dp(float x){return Math.round(x*context.getResources().getDisplayMetrics().density);}
 GradientDrawable shape(int fill, int outline, float radius){GradientDrawable d=new GradientDrawable();d.setColor(fill);d.setCornerRadius(dp(radius));if(outline!=0)d.setStroke(dp(2),outline);return d;}
 StateListDrawable rowBackground(){StateListDrawable d=new StateListDrawable();d.addState(new int[]{android.R.attr.state_pressed},shape(focus,accent,6));d.addState(new int[]{android.R.attr.state_selected},shape(focus,accent,6));d.addState(new int[]{android.R.attr.state_focused},shape(focus,accent,6));d.addState(new int[]{},shape(card,0,6));return d;}
 TextView label(String value,float sp,int color,boolean bold){TextView t=new TextView(context);t.setText(value);t.setTextSize(sp);t.setTextColor(color);if(bold)t.setTypeface(Typeface.DEFAULT,Typeface.BOLD);t.setGravity(Gravity.CENTER_VERTICAL);t.setIncludeFontPadding(false);return t;}
 LinearLayout vertical(){LinearLayout v=new LinearLayout(context);v.setOrientation(LinearLayout.VERTICAL);v.setBackgroundColor(page);return v;}
 LinearLayout horizontal(){LinearLayout v=new LinearLayout(context);v.setOrientation(LinearLayout.HORIZONTAL);return v;}
 TextView soft(String text,Runnable action){TextView t=label(text,13,this.text,true);t.setGravity(Gravity.CENTER);t.setFocusable(false);if(action!=null)t.setOnClickListener(v->action.run());return t;}
 int dialogTheme(){return dark?android.R.style.Theme_Material_Dialog_Alert:android.R.style.Theme_Material_Light_Dialog_Alert;}
 void dialog(android.app.AlertDialog d){if(d.getWindow()!=null)d.getWindow().setBackgroundDrawable(shape(card,accent,8));for(int who:new int[]{android.content.DialogInterface.BUTTON_POSITIVE,android.content.DialogInterface.BUTTON_NEGATIVE,android.content.DialogInterface.BUTTON_NEUTRAL})if(d.getButton(who)!=null)d.getButton(who).setTextColor(accent);}
 static int activityTheme(Context c){return new Look(c).dark?android.R.style.Theme_Material_NoActionBar:android.R.style.Theme_Material_Light_NoActionBar;}
 void systemBars(android.app.Activity a){a.getWindow().setStatusBarColor(bar);a.getWindow().setNavigationBarColor(Color.TRANSPARENT);a.getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_HIDE_NAVIGATION|View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY|(!dark&&android.os.Build.VERSION.SDK_INT>=23?View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR:0));}
}
