package com.google.android.gms.internal;

import android.location.Location;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzcef extends zzcem {
    private /* synthetic */ Location zzilh;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzcef(zzceb zzceb, GoogleApiClient googleApiClient, Location location) {
        super(googleApiClient);
        this.zzilh = location;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzcfk zzcfk) throws RemoteException {
        zzcfk.zzc(this.zzilh);
        setResult((zzcef) Status.zzfni);
    }
}
