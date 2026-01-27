package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.data.Subscription;
import com.google.android.gms.fitness.request.zzbj;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbzl extends zzbwg {
    private /* synthetic */ Subscription zzhfi;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzl(zzbzi zzbzi, GoogleApiClient googleApiClient, Subscription subscription) {
        super(googleApiClient);
        this.zzhfi = subscription;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwb zzbwb) throws RemoteException {
        ((zzbxq) zzbwb.zzakn()).zza(new zzbj(this.zzhfi, false, new zzcac(this)));
    }
}
