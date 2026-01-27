package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.fitness.data.zzt;
import com.google.android.gms.fitness.request.SensorRequest;
import com.google.android.gms.fitness.request.zzao;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbzr extends zzbwm {
    private /* synthetic */ SensorRequest zzgzo;
    private /* synthetic */ zzt zzhfl;
    private /* synthetic */ PendingIntent zzhfm;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzr(zzbzp zzbzp, GoogleApiClient googleApiClient, SensorRequest sensorRequest, zzt zzt, PendingIntent pendingIntent) {
        super(googleApiClient);
        this.zzgzo = sensorRequest;
        this.zzhfl = zzt;
        this.zzhfm = pendingIntent;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwh zzbwh) throws RemoteException {
        ((zzbxs) zzbwh.zzakn()).zza(new zzao(this.zzgzo, this.zzhfl, this.zzhfm, new zzcac(this)));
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
