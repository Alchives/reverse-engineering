package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.DataUpdateRequest;

/* loaded from: classes.dex */
final class zzbzb extends zzbwa {
    private /* synthetic */ DataUpdateRequest zzhez;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzb(zzbyy zzbyy, GoogleApiClient googleApiClient, DataUpdateRequest dataUpdateRequest) {
        super(googleApiClient);
        this.zzhez = dataUpdateRequest;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbvv zzbvv) throws RemoteException {
        ((zzbxo) zzbvv.zzakn()).zza(new DataUpdateRequest(this.zzhez, new zzcac(this)));
    }
}
