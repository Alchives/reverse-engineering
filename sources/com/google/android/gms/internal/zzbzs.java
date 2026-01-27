package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.fitness.data.zzt;
import com.google.android.gms.fitness.request.zzar;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbzs extends zzbwm {
    private /* synthetic */ PendingIntent zzhfb;
    private /* synthetic */ zzt zzhfn;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzs(zzbzp zzbzp, GoogleApiClient googleApiClient, zzt zzt, PendingIntent pendingIntent) {
        super(googleApiClient);
        this.zzhfn = zzt;
        this.zzhfb = pendingIntent;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwh zzbwh) throws RemoteException {
        ((zzbxs) zzbwh.zzakn()).zza(new zzar(this.zzhfn, this.zzhfb, new zzcac(this)));
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzbwm
    public final Status zzab(Status status) {
        return status;
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzbwm, com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return zzb(status);
    }
}
