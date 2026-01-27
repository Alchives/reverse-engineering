package com.google.android.gms.location;

import android.os.RemoteException;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.common.api.internal.zzcq;
import com.google.android.gms.internal.zzcfk;
import com.google.android.gms.internal.zzcfo;
import com.google.android.gms.location.FusedLocationProviderClient;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
final class zzi extends zzcq<zzcfk, LocationCallback> {
    private /* synthetic */ zzci zzhlf;
    private /* synthetic */ zzcfo zziiw;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzi(FusedLocationProviderClient fusedLocationProviderClient, zzci zzci, zzcfo zzcfo, zzci zzci2) {
        super(zzci);
        this.zziiw = zzcfo;
        this.zzhlf = zzci2;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzcq
    public final /* synthetic */ void zzb(zzcfk zzcfk, TaskCompletionSource taskCompletionSource) throws RemoteException {
        zzcfk.zza(this.zziiw, this.zzhlf, new FusedLocationProviderClient.zza(taskCompletionSource));
    }
}
