package com.google.android.gms.common.api.internal;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzay implements Runnable {
    private /* synthetic */ zzao zzfrl;

    private zzay(zzao zzao) {
        this.zzfrl = zzao;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzay(zzao zzao, zzap zzap) {
        this(zzao);
    }

    @Override // java.lang.Runnable
    public void run() {
        this.zzfrl.zzfps.lock();
        try {
            try {
                if (!Thread.interrupted()) {
                    zzaib();
                }
            } catch (RuntimeException e) {
                this.zzfrl.zzfqv.zza(e);
            }
        } finally {
            this.zzfrl.zzfps.unlock();
        }
    }

    protected abstract void zzaib();
}
