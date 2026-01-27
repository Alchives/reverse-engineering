package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.StartBleScanRequest;

/* loaded from: classes.dex */
final class zzbyj extends zzbvj {
    private /* synthetic */ StartBleScanRequest zzheo;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbyj(zzbyi zzbyi, GoogleApiClient googleApiClient, StartBleScanRequest startBleScanRequest) {
        super(googleApiClient);
        this.zzheo = startBleScanRequest;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbve zzbve) throws RemoteException {
        ((zzbxi) zzbve.zzakn()).zza(new StartBleScanRequest(this.zzheo, new zzcac(this)));
    }
}
