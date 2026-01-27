package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzdd;
import com.google.android.gms.common.api.internal.zzde;
import com.google.android.gms.tasks.TaskCompletionSource;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzawv extends zzdd<zzawr, Void> {
    private TaskCompletionSource<Void> zzedx;

    private zzawv() {
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzawv(zzawt zzawt) {
        this();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.zzdd
    public final /* synthetic */ void zza(zzawr zzawr, TaskCompletionSource<Void> taskCompletionSource) throws RemoteException {
        this.zzedx = taskCompletionSource;
        zza((zzawn) zzawr.zzakn());
    }

    protected abstract void zza(zzawn zzawn) throws RemoteException;

    /* access modifiers changed from: protected */
    public final void zzh(Status status) {
        zzde.zza(status, null, this.zzedx);
    }
}
