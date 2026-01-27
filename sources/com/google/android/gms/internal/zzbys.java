package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.fitness.request.zzs;
import com.google.android.gms.fitness.result.DataTypeResult;

/* loaded from: classes.dex */
final class zzbys extends zzbvn<DataTypeResult> {
    private /* synthetic */ String zzhet;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbys(zzbyq zzbyq, GoogleApiClient googleApiClient, String str) {
        super(googleApiClient);
        this.zzhet = str;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbvk zzbvk) throws RemoteException {
        ((zzbxk) zzbvk.zzakn()).zza(new zzs(this.zzhet, new zzbyu(this, null)));
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return DataTypeResult.zzad(status);
    }
}
