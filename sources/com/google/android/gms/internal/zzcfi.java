package com.google.android.gms.internal;

import android.location.Location;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.location.LocationListener;
import com.google.android.gms.location.zzt;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzcfi extends zzt {
    private final zzci<LocationListener> zzfus;

    /* access modifiers changed from: package-private */
    public zzcfi(zzci<LocationListener> zzci) {
        this.zzfus = zzci;
    }

    @Override // com.google.android.gms.location.zzs
    public final synchronized void onLocationChanged(Location location) {
        this.zzfus.zza(new zzcfj(this, location));
    }

    public final synchronized void release() {
        this.zzfus.clear();
    }
}
