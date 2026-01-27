package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.fitness.request.zzaj;
import com.google.android.gms.fitness.result.ListSubscriptionsResult;

/* loaded from: classes.dex */
final class zzbzk extends zzbwe<ListSubscriptionsResult> {
    private /* synthetic */ DataType zzhfd;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzk(zzbzi zzbzi, GoogleApiClient googleApiClient, DataType dataType) {
        super(googleApiClient);
        this.zzhfd = dataType;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwb zzbwb) throws RemoteException {
        ((zzbxq) zzbwb.zzakn()).zza(new zzaj(this.zzhfd, new zzbzo(this, null)));
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return ListSubscriptionsResult.zzae(status);
    }
}
