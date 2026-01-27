package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.DataDeleteRequest;

/* loaded from: classes.dex */
final class zzbza extends zzbwa {
    private /* synthetic */ DataDeleteRequest zzhey;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbza(zzbyy zzbyy, GoogleApiClient googleApiClient, DataDeleteRequest dataDeleteRequest) {
        super(googleApiClient);
        this.zzhey = dataDeleteRequest;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbvv zzbvv) throws RemoteException {
        ((zzbxo) zzbvv.zzakn()).zza(new DataDeleteRequest(this.zzhey, new zzcac(this)));
    }
}
