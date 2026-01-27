package com.google.android.gms.common.internal;

import android.os.Bundle;
import com.google.android.gms.common.api.GoogleApiClient;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzac implements zzf {
    private /* synthetic */ GoogleApiClient.ConnectionCallbacks zzfzz;

    /* access modifiers changed from: package-private */
    public zzac(GoogleApiClient.ConnectionCallbacks connectionCallbacks) {
        this.zzfzz = connectionCallbacks;
    }

    @Override // com.google.android.gms.common.internal.zzf
    public final void onConnected(Bundle bundle) {
        this.zzfzz.onConnected(bundle);
    }

    @Override // com.google.android.gms.common.internal.zzf
    public final void onConnectionSuspended(int i) {
        this.zzfzz.onConnectionSuspended(i);
    }
}
