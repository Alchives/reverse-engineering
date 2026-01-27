package com.google.android.gms.internal;

import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.location.LocationAvailability;
import com.google.android.gms.location.LocationCallback;
import com.google.android.gms.location.LocationResult;
import com.google.android.gms.location.zzq;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzcfe extends zzq {
    private final zzci<LocationCallback> zzfus;

    /* access modifiers changed from: package-private */
    public zzcfe(zzci<LocationCallback> zzci) {
        this.zzfus = zzci;
    }

    @Override // com.google.android.gms.location.zzp
    public final void onLocationAvailability(LocationAvailability locationAvailability) {
        this.zzfus.zza(new zzcfg(this, locationAvailability));
    }

    @Override // com.google.android.gms.location.zzp
    public final void onLocationResult(LocationResult locationResult) {
        this.zzfus.zza(new zzcff(this, locationResult));
    }

    public final synchronized void release() {
        this.zzfus.clear();
    }
}
