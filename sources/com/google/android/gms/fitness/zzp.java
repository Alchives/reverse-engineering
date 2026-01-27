package com.google.android.gms.fitness;

import android.os.RemoteException;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.common.api.internal.zzck;
import com.google.android.gms.common.api.internal.zzdn;
import com.google.android.gms.fitness.request.OnDataPointListener;
import com.google.android.gms.fitness.request.zzal;
import com.google.android.gms.fitness.request.zzan;
import com.google.android.gms.fitness.request.zzar;
import com.google.android.gms.internal.zzbwh;
import com.google.android.gms.internal.zzbxs;
import com.google.android.gms.internal.zzcac;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
final class zzp extends zzdn<zzbwh, OnDataPointListener> {
    private /* synthetic */ zzci zzgpb;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzp(SensorsClient sensorsClient, zzck zzck, zzci zzci) {
        super(zzck);
        this.zzgpb = zzci;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzdn
    public final /* synthetic */ void zzc(zzbwh zzbwh, TaskCompletionSource taskCompletionSource) throws RemoteException {
        zzbwh zzbwh2 = zzbwh;
        zzal zzd = zzan.zzaqv().zzd(this.zzgpb);
        if (zzd == null) {
            taskCompletionSource.setResult(false);
            return;
        }
        ((zzbxs) zzbwh2.zzakn()).zza(new zzar(zzd, null, zzcac.zzb(taskCompletionSource)));
    }
}
