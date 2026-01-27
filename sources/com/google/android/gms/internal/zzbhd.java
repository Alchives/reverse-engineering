package com.google.android.gms.internal;

import android.content.Context;
import com.google.android.gms.common.util.zzq;

/* loaded from: classes.dex */
public final class zzbhd {
    private static Context zzgfe;
    private static Boolean zzgff;

    public static synchronized boolean zzcz(Context context) {
        boolean z;
        Boolean bool;
        synchronized (zzbhd.class) {
            Context applicationContext = context.getApplicationContext();
            Context context2 = zzgfe;
            if (context2 != null && (bool = zzgff) != null && context2 == applicationContext) {
                return bool.booleanValue();
            }
            zzgff = null;
            if (zzq.isAtLeastO()) {
                z = Boolean.valueOf(applicationContext.getPackageManager().isInstantApp());
            } else {
                try {
                    context.getClassLoader().loadClass("com.google.android.instantapps.supervisor.InstantAppsRuntime");
                    zzgff = true;
                } catch (ClassNotFoundException unused) {
                    z = false;
                }
                zzgfe = applicationContext;
                return zzgff.booleanValue();
            }
            zzgff = z;
            zzgfe = applicationContext;
            return zzgff.booleanValue();
        }
    }
}
