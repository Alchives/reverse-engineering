package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.zzaa;

/* loaded from: classes.dex */
final class zzbyt extends zzbvp {
    /* access modifiers changed from: package-private */
    public zzbyt(zzbyq zzbyq, GoogleApiClient googleApiClient) {
        super(googleApiClient);
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbvk zzbvk) throws RemoteException {
        ((zzbxk) zzbvk.zzakn()).zza(new zzaa(new zzcac(this)));
    }
}
