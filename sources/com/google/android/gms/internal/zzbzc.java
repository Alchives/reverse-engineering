package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.DataUpdateListenerRegistrationRequest;

/* loaded from: classes.dex */
final class zzbzc extends zzbwa {
    private /* synthetic */ DataUpdateListenerRegistrationRequest zzhfa;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzc(zzbyy zzbyy, GoogleApiClient googleApiClient, DataUpdateListenerRegistrationRequest dataUpdateListenerRegistrationRequest) {
        super(googleApiClient);
        this.zzhfa = dataUpdateListenerRegistrationRequest;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbvv zzbvv) throws RemoteException {
        ((zzbxo) zzbvv.zzakn()).zza(new DataUpdateListenerRegistrationRequest(this.zzhfa, new zzcac(this)));
    }
}
