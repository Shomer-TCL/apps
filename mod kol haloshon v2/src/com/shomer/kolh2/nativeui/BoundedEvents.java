package com.shomer.kolh2.nativeui;
import java.util.ArrayDeque;

/** Debug-session ring policy; caller provides synchronization. */
final class BoundedEvents {
    static final int CAPACITY=5000;
    private BoundedEvents(){}
    static int append(ArrayDeque<String> events,String value,int discarded){
        if(events.size()>=CAPACITY){
            events.removeFirst();
            if(discarded<Integer.MAX_VALUE)discarded++;
        }
        events.addLast(value);
        return discarded;
    }
}
