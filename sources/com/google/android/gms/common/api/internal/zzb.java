package com.google.android.gms.common.api.internal;

import android.os.DeadObjectException;
import android.os.RemoteException;
import com.google.android.gms.common.api.ApiException;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
abstract class zzb<T> extends zza {
    protected final TaskCompletionSource<T> zzedx;

    public zzb(int i, TaskCompletionSource<T> taskCompletionSource) {
        super(i);
        this.zzedx = taskCompletionSource;
    }

    @Override // com.google.android.gms.common.api.internal.zza
    public void zza(zzae zzae, boolean z) {
    }

    @Override // com.google.android.gms.common.api.internal.zza
    public final void zza(zzbo<?> zzbo) throws DeadObjectException {
        try {
            zzb(zzbo);
        } catch (DeadObjectException e) {
            zzs(zza.zza(e));
            throw e;
        } catch (RemoteException e2) {
            zzs(zza.zza(e2));
        }
    }

    protected abstract void zzb(zzbo<?> zzbo) throws RemoteException;

    @Override // com.google.android.gms.common.api.internal.zza
    public void zzs(Status status) {
        this.zzedx.trySetException(new ApiException(status));
    }
}
