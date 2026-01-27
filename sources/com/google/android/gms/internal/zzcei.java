package com.google.android.gms.internal;

import android.os.Looper;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.internal.zzcm;
import com.google.android.gms.location.LocationCallback;
import com.google.android.gms.location.LocationRequest;

/* loaded from: classes.dex */
final class zzcei extends zzcem {
    private /* synthetic */ LocationRequest zzild;
    private /* synthetic */ LocationCallback zzilf;
    private /* synthetic */ Looper zzili;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzcei(zzceb zzceb, GoogleApiClient googleApiClient, LocationRequest locationRequest, LocationCallback locationCallback, Looper looper) {
        super(googleApiClient);
        this.zzild = locationRequest;
        this.zzilf = locationCallback;
        this.zzili = looper;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzcfk zzcfk) throws RemoteException {
        zzcfk.zza(zzcfo.zza(this.zzild), zzcm.zzb(this.zzilf, zzcgc.zzb(this.zzili), LocationCallback.class.getSimpleName()), new zzcen(this));
    }
}
