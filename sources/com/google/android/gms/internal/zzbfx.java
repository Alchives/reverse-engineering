package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;

/* loaded from: classes.dex */
final class zzbfx extends zzbga {
    /* access modifiers changed from: package-private */
    public zzbfx(zzbfw zzbfw, GoogleApiClient googleApiClient) {
        super(googleApiClient);
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbgb zzbgb) throws RemoteException {
        ((zzbge) zzbgb.zzakn()).zza(new zzbfy(this));
    }
}
