package com.shomer.kolh2.nativeui;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.nio.charset.StandardCharsets;

/** Host-only actual production buffer policy test with synthetic events. */
public final class BoundedEventsQa {
    static void check(boolean pass,String label){if(!pass)throw new AssertionError(label);System.out.println("PASS "+label);}
    public static void main(String[] args){
        ArrayDeque<String> events=new ArrayDeque<>();int dropped=0;
        String suffix=" navigation action=down result=focus selected=button active=none editing=false visible=true route_changed=false viewport=240x232 selected_xy=4,80 scroll_y=0";
        for(int i=0;i<5000;i++)dropped=BoundedEvents.append(events,i+suffix,dropped);
        check(BoundedEvents.CAPACITY==5000&&events.size()==5000&&dropped==0,"exact 5,000 events retained without eviction");
        dropped=BoundedEvents.append(events,5000+suffix,dropped);
        check(events.size()==5000&&dropped==1&&events.getFirst().startsWith("1 ")&&events.getLast().startsWith("5000 "),"first overflow evicts exactly oldest event");
        for(int i=5001;i<6500;i++)dropped=BoundedEvents.append(events,i+suffix,dropped);
        check(events.size()==5000&&dropped==1500&&events.getFirst().startsWith("1500 ")&&events.getLast().startsWith("6499 "),"bounded chronological ring and exact drop count");
        long t=System.nanoTime();ArrayList<String> snapshot=new ArrayList<>(events);long snapshotMicros=(System.nanoTime()-t)/1000;
        dropped=BoundedEvents.append(events,6500+suffix,dropped);
        check(snapshot.size()==5000&&snapshot.get(0).startsWith("1500 ")&&snapshot.get(4999).startsWith("6499 "),"export snapshot remains unchanged by later activity");
        t=System.nanoTime();StringBuilder b=new StringBuilder();for(String event:snapshot)b.append(event).append('\n');byte[] bytes=b.toString().getBytes(StandardCharsets.UTF_8);
        long encodeMicros=(System.nanoTime()-t)/1000;
        check(bytes.length>500000&&bytes.length<2000000,"synthetic 5,000-event report serializes within bounded fixture size");
        System.out.println("Host-only timings: snapshot_us="+snapshotMicros+" format_utf8_us="+encodeMicros+" event_bytes="+bytes.length);
    }
}
