package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;

/* loaded from: classes.dex */
final class zzbr implements Runnable {
    private /* synthetic */ zzbo zzftr;
    private /* synthetic */ ConnectionResult zzfts;

    /* access modifiers changed from: package-private */
    public zzbr(zzbo zzbo, ConnectionResult connectionResult) {
        this.zzftr = zzbo;
        this.zzfts = connectionResult;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzftr.onConnectionFailed(this.zzfts);
    }
}
