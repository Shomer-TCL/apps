package com.shomer.test;
import java.lang.reflect.*;

/** Only the exact synthetic missing-row fixture in the ephemeral guest DB. */
public final class FixtureRows {
    public static void main(String[] args)throws Exception{
        if(args.length!=0)throw new IllegalArgumentException("no arguments");
        Class<?> db=Class.forName("android.database.sqlite.SQLiteDatabase");
        Class<?> factory=Class.forName("android.database.sqlite.SQLiteDatabase$CursorFactory");
        Class<?> cursor=Class.forName("android.database.Cursor");
        String path="/data/user/0/com.shomer.jstream/databases/stations.db";
        // OPEN_READWRITE (no create). Runtime owner is CI's disposable root guest.
        Object d=db.getMethod("openDatabase",String.class,factory,int.class).invoke(null,path,null,0);
        try{
            Method delete=db.getMethod("delete",String.class,String.class,String[].class);
            Object count=delete.invoke(d,"stations","_id=? AND name=? AND url LIKE ?",(Object)new String[]{"fixture-missing","Synthetic H Vanished Row","http://127.0.0.1:%/missing/"});
            if(!Integer.valueOf(1).equals(count))throw new AssertionError("expected exact one synthetic row");
            System.out.println("PASS exact synthetic fixture row removed");
        }finally{db.getMethod("close").invoke(d);}
    }
}
