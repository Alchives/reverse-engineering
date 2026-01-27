package com.google.android.gms.common.api.internal;

/* loaded from: classes.dex */
final class zzbt implements Runnable {
    private /* synthetic */ zzbs zzftt;

    /* access modifiers changed from: package-private */
    public zzbt(zzbs zzbs) {
        this.zzftt = zzbs;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzftt.zzftr.zzfpv.disconnect();
    }
}
