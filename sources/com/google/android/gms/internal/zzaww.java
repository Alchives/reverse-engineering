package com.google.android.gms.internal;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.auth.api.proxy.ProxyApi;
import com.google.android.gms.auth.api.zzd;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzm;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzaww extends zzm<ProxyApi.ProxyResult, zzawi> {
    public zzaww(GoogleApiClient googleApiClient) {
        super(zzd.API, googleApiClient);
    }

    @Override // com.google.android.gms.common.api.internal.zzm, com.google.android.gms.common.api.internal.zzn
    public final /* bridge */ /* synthetic */ void setResult(Object obj) {
        super.setResult((zzaww) ((ProxyApi.ProxyResult) obj));
    }

    protected abstract void zza(Context context, zzawl zzawl) throws RemoteException;

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzawi zzawi) throws RemoteException {
        zzawi zzawi2 = zzawi;
        zza(zzawi2.getContext(), (zzawl) zzawi2.zzakn());
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return new zzaxa(status);
    }
}
