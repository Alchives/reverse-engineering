package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.zzbl;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbyn extends zzbvj {
    private /* synthetic */ String zzheq;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbyn(zzbyi zzbyi, GoogleApiClient googleApiClient, String str) {
        super(googleApiClient);
        this.zzheq = str;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbve zzbve) throws RemoteException {
        ((zzbxi) zzbve.zzakn()).zza(new zzbl(this.zzheq, new zzcac(this)));
    }
}
