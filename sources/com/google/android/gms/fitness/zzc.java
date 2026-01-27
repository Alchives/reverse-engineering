package com.google.android.gms.fitness;

import android.os.RemoteException;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.common.api.internal.zzcq;
import com.google.android.gms.fitness.request.BleScanCallback;
import com.google.android.gms.fitness.request.StartBleScanRequest;
import com.google.android.gms.fitness.request.zzd;
import com.google.android.gms.internal.zzbve;
import com.google.android.gms.internal.zzbxi;
import com.google.android.gms.internal.zzcac;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.List;

/* loaded from: classes.dex */
final class zzc extends zzcq<zzbve, BleScanCallback> {
    private /* synthetic */ zzci zzgpb;
    private /* synthetic */ List zzgyz;
    private /* synthetic */ int zzgza;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzc(BleClient bleClient, zzci zzci, zzci zzci2, List list, int i) {
        super(zzci);
        this.zzgpb = zzci2;
        this.zzgyz = list;
        this.zzgza = i;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzcq
    public final /* synthetic */ void zzb(zzbve zzbve, TaskCompletionSource taskCompletionSource) throws RemoteException {
        ((zzbxi) zzbve.zzakn()).zza(new StartBleScanRequest(this.zzgyz, zzd.zzaqt().zza(this.zzgpb), this.zzgza, zzcac.zza(taskCompletionSource)));
    }
}
