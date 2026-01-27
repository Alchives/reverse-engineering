package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzcw implements Runnable {
    private /* synthetic */ zzcv zzfuv;

    /* access modifiers changed from: package-private */
    public zzcw(zzcv zzcv) {
        this.zzfuv = zzcv;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzfuv.zzfuu.zzh(new ConnectionResult(4));
    }
}
