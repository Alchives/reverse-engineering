package com.google.android.gms.internal;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.auth.api.proxy.ProxyRequest;
import com.google.android.gms.common.api.GoogleApiClient;

/* loaded from: classes.dex */
final class zzawy extends zzaww {
    private /* synthetic */ ProxyRequest zzego;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzawy(zzawx zzawx, GoogleApiClient googleApiClient, ProxyRequest proxyRequest) {
        super(googleApiClient);
        this.zzego = proxyRequest;
    }

    @Override // com.google.android.gms.internal.zzaww
    protected final void zza(Context context, zzawl zzawl) throws RemoteException {
        zzawl.zza(new zzawz(this), this.zzego);
    }
}
