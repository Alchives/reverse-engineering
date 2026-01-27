package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzcdq extends zzcds {
    private /* synthetic */ long zzikq;
    private /* synthetic */ PendingIntent zzikr;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzcdq(zzcdp zzcdp, GoogleApiClient googleApiClient, long j, PendingIntent pendingIntent) {
        super(googleApiClient);
        this.zzikq = j;
        this.zzikr = pendingIntent;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzcfk zzcfk) throws RemoteException {
        zzcfk.zza(this.zzikq, this.zzikr);
        setResult((zzcdq) Status.zzfni);
    }
}
