package com.google.android.gms.internal;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.auth.api.credentials.CredentialRequest;
import com.google.android.gms.auth.api.credentials.CredentialRequestResult;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzavq extends zzavw<CredentialRequestResult> {
    private /* synthetic */ CredentialRequest zzegd;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzavq(zzavp zzavp, GoogleApiClient googleApiClient, CredentialRequest credentialRequest) {
        super(googleApiClient);
        this.zzegd = credentialRequest;
    }

    @Override // com.google.android.gms.internal.zzavw
    protected final void zza(Context context, zzawd zzawd) throws RemoteException {
        zzawd.zza(new zzavr(this), this.zzegd);
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return zzavo.zzf(status);
    }
}
