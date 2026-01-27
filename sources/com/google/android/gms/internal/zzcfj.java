package com.google.android.gms.internal;

import android.location.Location;
import com.google.android.gms.common.api.internal.zzcl;
import com.google.android.gms.location.LocationListener;

/* loaded from: classes.dex */
final class zzcfj implements zzcl<LocationListener> {
    private /* synthetic */ Location zzilt;

    /* access modifiers changed from: package-private */
    public zzcfj(zzcfi zzcfi, Location location) {
        this.zzilt = location;
    }

    @Override // com.google.android.gms.common.api.internal.zzcl
    public final void zzahz() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzcl
    public final /* synthetic */ void zzu(LocationListener locationListener) {
        locationListener.onLocationChanged(this.zzilt);
    }
}
