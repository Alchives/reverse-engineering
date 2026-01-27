package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.data.DataSet;
import com.google.android.gms.fitness.request.zzk;

/* loaded from: classes.dex */
final class zzbyz extends zzbwa {
    private /* synthetic */ DataSet zzhew;
    private /* synthetic */ boolean zzhex = false;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbyz(zzbyy zzbyy, GoogleApiClient googleApiClient, DataSet dataSet, boolean z) {
        super(googleApiClient);
        this.zzhew = dataSet;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbvv zzbvv) throws RemoteException {
        ((zzbxo) zzbvv.zzakn()).zza(new zzk(this.zzhew, new zzcac(this), this.zzhex));
    }
}
