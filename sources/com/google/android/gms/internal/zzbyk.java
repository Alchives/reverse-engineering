package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.BleScanCallback;
import com.google.android.gms.fitness.request.zzbh;

/* loaded from: classes.dex */
final class zzbyk extends zzbvj {
    private /* synthetic */ BleScanCallback zzhep;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbyk(zzbyi zzbyi, GoogleApiClient googleApiClient, BleScanCallback bleScanCallback) {
        super(googleApiClient);
        this.zzhep = bleScanCallback;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbve zzbve) throws RemoteException {
        ((zzbxi) zzbve.zzakn()).zza(new zzbh(this.zzhep, new zzcac(this)));
    }
}
