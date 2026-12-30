package com.khl.kiosk;
import java.util.Hashtable;
public class MyApp extends android.app.Application {
 public Hashtable<String,BookmarkItem> Bookmarks(){throw new AssertionError();}
 public Hashtable<String,RecentFileItem> RecentFiles(){throw new AssertionError();}
 public void getSettings(){throw new AssertionError();}
 public Boolean UseHebrew(){throw new AssertionError();}
 public Boolean RightJustify(){throw new AssertionError();}
 public boolean UseLocalMediaPlayer(){throw new AssertionError();}
 public String getLanguageSetting(){throw new AssertionError();}
 public void setLanguage(String s){throw new AssertionError();}
 public void setRightJustify(boolean b){throw new AssertionError();}
 public void setLocalMediaPlayer(boolean b){throw new AssertionError();}
}
