package com.google.android.gms.internal;

import com.google.android.gms.common.api.internal.zzcl;
import com.google.android.gms.location.LocationAvailability;
import com.google.android.gms.location.LocationCallback;

/* loaded from: classes.dex */
final class zzcfg implements zzcl<LocationCallback> {
    private /* synthetic */ LocationAvailability zzils;

    /* access modifiers changed from: package-private */
    public zzcfg(zzcfe zzcfe, LocationAvailability locationAvailability) {
        this.zzils = locationAvailability;
    }

    @Override // com.google.android.gms.common.api.internal.zzcl
    public final void zzahz() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzcl
    public final /* synthetic */ void zzu(LocationCallback locationCallback) {
        locationCallback.onLocationAvailability(this.zzils);
    }
}
