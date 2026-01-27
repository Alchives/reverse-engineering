package com.google.android.gms.location;

import android.os.RemoteException;
import com.google.android.gms.common.api.internal.zzck;
import com.google.android.gms.common.api.internal.zzdn;
import com.google.android.gms.internal.zzcfk;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
final class zzj extends zzdn<zzcfk, LocationCallback> {
    private /* synthetic */ FusedLocationProviderClient zziix;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzj(FusedLocationProviderClient fusedLocationProviderClient, zzck zzck) {
        super(zzck);
        this.zziix = fusedLocationProviderClient;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzdn
    public final /* synthetic */ void zzc(zzcfk zzcfk, TaskCompletionSource taskCompletionSource) throws RemoteException {
        try {
            zzcfk.zzb(zzajo(), FusedLocationProviderClient.zza(this.zziix, taskCompletionSource));
        } catch (RuntimeException e) {
            taskCompletionSource.trySetException(e);
        }
    }
}
