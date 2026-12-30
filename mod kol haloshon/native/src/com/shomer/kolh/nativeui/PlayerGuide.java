package com.shomer.kolh.nativeui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;

/** One-time native keypad guide; repeatable from Settings. */
final class PlayerGuide {
    private static final String SHOWN="playerGuide257";
    static void showFirst(Activity a,boolean he){
        SharedPreferences prefs=a.getSharedPreferences("ShomerNative",0);
        if(prefs.getBoolean(SHOWN,false))return;
        show(a,he,()->prefs.edit().putBoolean(SHOWN,true).apply());
    }
    static void show(Activity a,boolean he){show(a,he,()->{});}
    private static void show(Activity a,boolean he,Runnable dismissed){
        if(a.isFinishing())return;
        Look look=new Look(a);
        String message=he?"אישור: נגן / השהה\nשמאל וימין: דילוג 25 שניות\nלחיצה ארוכה: דילוג מהיר, שחרר לאישור\nלמעלה: מסך מלא\nלמטה: סיבוב וידאו\nחזרה: יציאה ממסך מלא או מהנגן":"OK: play / pause\nLeft / Right: seek 25 seconds\nHold Left / Right: fast seek, release to jump\nUp: toggle full screen\nDown: rotate video\nBack: exit full screen or player";
        AlertDialog d=new AlertDialog.Builder(a,look.dialogTheme()).setTitle(he?"מקשי הנגן":"Player controls").setMessage(message).setPositiveButton(he?"הבנתי":"Got it",null).create();
        d.setOnDismissListener(x->dismissed.run());d.show();look.dialog(d);
    }
}
