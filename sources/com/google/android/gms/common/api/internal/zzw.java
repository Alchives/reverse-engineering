package com.google.android.gms.common.api.internal;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzw implements Runnable {
    private /* synthetic */ zzv zzfpu;

    /* access modifiers changed from: package-private */
    public zzw(zzv zzv) {
        this.zzfpu = zzv;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.zzfpu.zzfps.lock();
        try {
            this.zzfpu.zzahl();
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }
}
