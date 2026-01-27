package com.google.android.gms.common.api.internal;

import android.os.Bundle;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.GoogleApiClient;

/* loaded from: classes.dex */
final class zzax implements GoogleApiClient.ConnectionCallbacks, GoogleApiClient.OnConnectionFailedListener {
    private /* synthetic */ zzao zzfrl;

    private zzax(zzao zzao) {
        this.zzfrl = zzao;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzax(zzao zzao, zzap zzap) {
        this(zzao);
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.ConnectionCallbacks
    public final void onConnected(Bundle bundle) {
        this.zzfrl.zzfrd.zza(new zzav(this.zzfrl));
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.OnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        this.zzfrl.zzfps.lock();
        try {
            if (this.zzfrl.zzd(connectionResult)) {
                this.zzfrl.zzaif();
                this.zzfrl.zzaid();
            } else {
                this.zzfrl.zze(connectionResult);
            }
        } finally {
            this.zzfrl.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.ConnectionCallbacks
    public final void onConnectionSuspended(int i) {
    }
}
