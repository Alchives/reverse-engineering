package com.google.android.gms.auth.api.signin.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzj extends zzl<Status> {
    /* access modifiers changed from: package-private */
    public zzj(GoogleApiClient googleApiClient) {
        super(googleApiClient);
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzd zzd) throws RemoteException {
        zzd zzd2 = zzd;
        ((zzu) zzd2.zzakn()).zzc(new zzk(this), zzd2.zzabk());
    }

    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    protected final /* synthetic */ Result zzb(Status status) {
        return status;
    }
}
