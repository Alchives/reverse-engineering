package com.google.android.gms.common.util;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.PowerManager;
import android.os.SystemClock;

/* loaded from: classes.dex */
public final class zzj {
    private static long zzgem;
    private static IntentFilter zzgel = new IntentFilter("android.intent.action.BATTERY_CHANGED");
    private static float zzgen = Float.NaN;

    public static int zzcw(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return -1;
        }
        Intent registerReceiver = context.getApplicationContext().registerReceiver(null, zzgel);
        int i = 0;
        if (((registerReceiver == null ? 0 : registerReceiver.getIntExtra("plugged", 0)) & 7) != 0) {
            i = 1;
        }
        PowerManager powerManager = (PowerManager) context.getSystemService("power");
        if (powerManager == null) {
            return -1;
        }
        boolean isInteractive = zzq.zzamm() ? powerManager.isInteractive() : powerManager.isScreenOn();
        int i2 = isInteractive ? 1 : 0;
        int i3 = isInteractive ? 1 : 0;
        int i4 = isInteractive ? 1 : 0;
        return (i2 << 1) | i;
    }

    public static synchronized float zzcx(Context context) {
        synchronized (zzj.class) {
            if (SystemClock.elapsedRealtime() - zzgem >= 60000 || Float.isNaN(zzgen)) {
                Intent registerReceiver = context.getApplicationContext().registerReceiver(null, zzgel);
                if (registerReceiver != null) {
                    zzgen = ((float) registerReceiver.getIntExtra("level", -1)) / ((float) registerReceiver.getIntExtra("scale", -1));
                }
                zzgem = SystemClock.elapsedRealtime();
                return zzgen;
            }
            return zzgen;
        }
    }
}
