package com.google.android.gms.common.api.internal;

import android.os.Looper;
import com.google.android.gms.common.internal.zzbq;
import java.util.Collections;
import java.util.Set;
import java.util.WeakHashMap;

/* loaded from: classes.dex */
public final class zzcm {
    private final Set<zzci<?>> zzfab = Collections.newSetFromMap(new WeakHashMap());

    public static <L> zzci<L> zzb(L l, Looper looper, String str) {
        zzbq.checkNotNull(l, "Listener must not be null");
        zzbq.checkNotNull(looper, "Looper must not be null");
        zzbq.checkNotNull(str, "Listener type must not be null");
        return new zzci<>(looper, l, str);
    }

    public static <L> zzck<L> zzb(L l, String str) {
        zzbq.checkNotNull(l, "Listener must not be null");
        zzbq.checkNotNull(str, "Listener type must not be null");
        zzbq.zzh(str, "Listener type must not be empty");
        return new zzck<>(l, str);
    }

    public final void release() {
        for (zzci<?> zzci : this.zzfab) {
            zzci.clear();
        }
        this.zzfab.clear();
    }

    public final <L> zzci<L> zza(L l, Looper looper, String str) {
        zzci<L> zzb = zzb(l, looper, str);
        this.zzfab.add(zzb);
        return zzb;
    }
}
