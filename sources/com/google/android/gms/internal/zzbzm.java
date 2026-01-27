package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.fitness.request.zzbn;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbzm extends zzbwg {
    private /* synthetic */ DataType zzhfd;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzm(zzbzi zzbzi, GoogleApiClient googleApiClient, DataType dataType) {
        super(googleApiClient);
        this.zzhfd = dataType;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwb zzbwb) throws RemoteException {
        ((zzbxq) zzbwb.zzakn()).zza(new zzbn(this.zzhfd, null, new zzcac(this)));
    }
}
