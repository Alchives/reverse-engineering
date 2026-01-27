package com.google.android.gms.common.api.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
public final class zzd extends zzb<Void> {
    private zzcq<Api.zzb, ?> zzfnq;
    private zzdn<Api.zzb, ?> zzfnr;

    public zzd(zzcr zzcr, TaskCompletionSource<Void> taskCompletionSource) {
        super(3, taskCompletionSource);
        this.zzfnq = zzcr.zzfnq;
        this.zzfnr = zzcr.zzfnr;
    }

    @Override // com.google.android.gms.common.api.internal.zzb, com.google.android.gms.common.api.internal.zza
    public final /* bridge */ /* synthetic */ void zza(zzae zzae, boolean z) {
    }

    @Override // com.google.android.gms.common.api.internal.zzb
    public final void zzb(zzbo<?> zzbo) throws RemoteException {
        this.zzfnq.zzb(zzbo.zzahp(), this.zzedx);
        if (this.zzfnq.zzajo() != null) {
            zzbo.zzaiy().put(this.zzfnq.zzajo(), new zzcr(this.zzfnq, this.zzfnr));
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzb, com.google.android.gms.common.api.internal.zza
    public final /* bridge */ /* synthetic */ void zzs(Status status) {
        super.zzs(status);
    }
}
