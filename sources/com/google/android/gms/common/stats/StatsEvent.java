package com.google.android.gms.common.stats;

import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.internal.zzbfm;

/* loaded from: classes.dex */
public abstract class StatsEvent extends zzbfm implements ReflectedParcelable {
    public abstract int getEventType();

    public abstract long getTimeMillis();

    @Override // java.lang.Object
    public String toString() {
        long timeMillis = getTimeMillis();
        int eventType = getEventType();
        long zzamd = zzamd();
        String zzame = zzame();
        return new StringBuilder("\t".length() + 51 + "\t".length() + String.valueOf(zzame).length()).append(timeMillis).append("\t").append(eventType).append("\t").append(zzamd).append(zzame).toString();
    }

    public abstract long zzamd();

    public abstract String zzame();
}
