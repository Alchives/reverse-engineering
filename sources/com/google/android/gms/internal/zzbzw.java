package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.SessionInsertRequest;

/* loaded from: classes.dex */
final class zzbzw extends zzbws {
    private /* synthetic */ SessionInsertRequest zzhfq;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzw(zzbzt zzbzt, GoogleApiClient googleApiClient, SessionInsertRequest sessionInsertRequest) {
        super(googleApiClient);
        this.zzhfq = sessionInsertRequest;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwn zzbwn) throws RemoteException {
        ((zzbxu) zzbwn.zzakn()).zza(new SessionInsertRequest(this.zzhfq, new zzcac(this)));
    }
}
