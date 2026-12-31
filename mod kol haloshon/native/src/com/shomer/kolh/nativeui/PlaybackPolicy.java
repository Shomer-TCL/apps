package com.shomer.kolh.nativeui;

/** Pure startup policy; preserve exact non-trivial resumes and all explicit seeks. */
final class PlaybackPolicy {
    private PlaybackPolicy(){}
    static final int EARLY_REMOTE_VIDEO_RESUME_MS=15000;
    static int startupPosition(boolean live,boolean video,boolean local,int saved,int duration){
        if(live||saved<=0||duration>0&&saved>=duration-10000)return 0;
        // Reopening a stalled stream a few seconds into its beginning should not
        // issue an additional network seek before attempting its first picture.
        if(video&&!local&&saved<EARLY_REMOTE_VIDEO_RESUME_MS)return 0;
        return saved;
    }
    static String resolution(int width,int height){
        if(width<=0||height<=0)return "unknown";
        int longSide=Math.max(width,height),shortSide=Math.min(width,height);
        if(longSide>=3840&&shortSide>=2160)return "uhd-or-higher";
        if(longSide>=1920&&shortSide>=1080)return "full-hd";
        if(longSide>=1280&&shortSide>=720)return "hd";
        return "below-hd";
    }
}
