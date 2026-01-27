package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.internal.zzcm;
import com.google.android.gms.location.LocationListener;

/* loaded from: classes.dex */
final class zzcek extends zzcem {
    private /* synthetic */ LocationListener zzile;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzcek(zzceb zzceb, GoogleApiClient googleApiClient, LocationListener locationListener) {
        super(googleApiClient);
        this.zzile = locationListener;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzcfk zzcfk) throws RemoteException {
        zzcfk.zza(zzcm.zzb(this.zzile, LocationListener.class.getSimpleName()), new zzcen(this));
    }
}
