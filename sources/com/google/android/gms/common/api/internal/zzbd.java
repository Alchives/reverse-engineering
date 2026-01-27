package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzbd implements GoogleApiClient.OnConnectionFailedListener {
    private /* synthetic */ zzda zzfsl;

    /* access modifiers changed from: package-private */
    public zzbd(zzba zzba, zzda zzda) {
        this.zzfsl = zzda;
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.OnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        this.zzfsl.setResult(new Status(8));
    }
}
