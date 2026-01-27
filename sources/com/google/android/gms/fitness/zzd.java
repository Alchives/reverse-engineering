package com.google.android.gms.fitness;

import android.os.RemoteException;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.common.api.internal.zzck;
import com.google.android.gms.common.api.internal.zzdn;
import com.google.android.gms.fitness.request.BleScanCallback;
import com.google.android.gms.fitness.request.zza;
import com.google.android.gms.fitness.request.zzbh;
import com.google.android.gms.internal.zzbve;
import com.google.android.gms.internal.zzbxi;
import com.google.android.gms.internal.zzcac;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
final class zzd extends zzdn<zzbve, BleScanCallback> {
    private /* synthetic */ zzci zzgpb;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzd(BleClient bleClient, zzck zzck, zzci zzci) {
        super(zzck);
        this.zzgpb = zzci;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzdn
    public final /* synthetic */ void zzc(zzbve zzbve, TaskCompletionSource taskCompletionSource) throws RemoteException {
        zzbve zzbve2 = zzbve;
        zza zzb = com.google.android.gms.fitness.request.zzd.zzaqt().zzb(this.zzgpb);
        if (zzb == null) {
            taskCompletionSource.setResult(false);
            return;
        }
        ((zzbxi) zzbve2.zzakn()).zza(new zzbh(zzb, zzcac.zzb(taskCompletionSource)));
    }
}
