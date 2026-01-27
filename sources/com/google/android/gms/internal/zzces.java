package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.location.zzag;

/* loaded from: classes.dex */
final class zzces extends zzcet {
    private /* synthetic */ zzag zzill;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzces(zzceq zzceq, GoogleApiClient googleApiClient, zzag zzag) {
        super(googleApiClient);
        this.zzill = zzag;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzcfk zzcfk) throws RemoteException {
        zzcfk.zza(this.zzill, this);
    }
}
