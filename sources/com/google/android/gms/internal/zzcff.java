package com.google.android.gms.internal;

import com.google.android.gms.common.api.internal.zzcl;
import com.google.android.gms.location.LocationCallback;
import com.google.android.gms.location.LocationResult;

/* loaded from: classes.dex */
final class zzcff implements zzcl<LocationCallback> {
    private /* synthetic */ LocationResult zzilr;

    /* access modifiers changed from: package-private */
    public zzcff(zzcfe zzcfe, LocationResult locationResult) {
        this.zzilr = locationResult;
    }

    @Override // com.google.android.gms.common.api.internal.zzcl
    public final void zzahz() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzcl
    public final /* synthetic */ void zzu(LocationCallback locationCallback) {
        locationCallback.onLocationResult(this.zzilr);
    }
}
