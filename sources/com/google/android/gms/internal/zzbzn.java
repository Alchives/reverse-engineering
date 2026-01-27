package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.request.zzbn;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbzn extends zzbwg {
    private /* synthetic */ DataSource zzhfj;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzn(zzbzi zzbzi, GoogleApiClient googleApiClient, DataSource dataSource) {
        super(googleApiClient);
        this.zzhfj = dataSource;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwb zzbwb) throws RemoteException {
        ((zzbxq) zzbwb.zzakn()).zza(new zzbn(null, this.zzhfj, new zzcac(this)));
    }
}
