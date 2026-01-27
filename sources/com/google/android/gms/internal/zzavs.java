package com.google.android.gms.internal;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.auth.api.credentials.Credential;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzavs extends zzavw<Status> {
    private /* synthetic */ Credential zzegf;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzavs(zzavp zzavp, GoogleApiClient googleApiClient, Credential credential) {
        super(googleApiClient);
        this.zzegf = credential;
    }

    @Override // com.google.android.gms.internal.zzavw
    protected final void zza(Context context, zzawd zzawd) throws RemoteException {
        zzawd.zza(new zzavv(this), new zzawf(this.zzegf));
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return status;
    }
}
