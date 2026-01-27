package com.google.android.gms.common.internal;

import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.GoogleApiClient;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzad implements zzg {
    private /* synthetic */ GoogleApiClient.OnConnectionFailedListener zzgaa;

    /* access modifiers changed from: package-private */
    public zzad(GoogleApiClient.OnConnectionFailedListener onConnectionFailedListener) {
        this.zzgaa = onConnectionFailedListener;
    }

    @Override // com.google.android.gms.common.internal.zzg
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        this.zzgaa.onConnectionFailed(connectionResult);
    }
}
