package com.google.android.gms.fitness;

import android.os.RemoteException;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.common.api.internal.zzcq;
import com.google.android.gms.fitness.request.OnDataPointListener;
import com.google.android.gms.fitness.request.SensorRequest;
import com.google.android.gms.fitness.request.zzan;
import com.google.android.gms.fitness.request.zzao;
import com.google.android.gms.internal.zzbwh;
import com.google.android.gms.internal.zzbxs;
import com.google.android.gms.internal.zzcac;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
final class zzo extends zzcq<zzbwh, OnDataPointListener> {
    private /* synthetic */ zzci zzgpb;
    private /* synthetic */ SensorRequest zzgzo;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzo(SensorsClient sensorsClient, zzci zzci, zzci zzci2, SensorRequest sensorRequest) {
        super(zzci);
        this.zzgpb = zzci2;
        this.zzgzo = sensorRequest;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzcq
    public final /* synthetic */ void zzb(zzbwh zzbwh, TaskCompletionSource taskCompletionSource) throws RemoteException {
        ((zzbxs) zzbwh.zzakn()).zza(new zzao(this.zzgzo, zzan.zzaqv().zzc(this.zzgpb), null, zzcac.zza(taskCompletionSource)));
    }
}
