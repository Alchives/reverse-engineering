package com.google.android.gms.tasks;

/* loaded from: classes.dex */
final class zzh implements Runnable {
    private /* synthetic */ Task zzkua;
    private /* synthetic */ zzg zzkug;

    /* access modifiers changed from: package-private */
    public zzh(zzg zzg, Task task) {
        this.zzkug = zzg;
        this.zzkua = task;
    }

    @Override // java.lang.Runnable
    public final void run() {
        synchronized (this.zzkug.mLock) {
            if (this.zzkug.zzkuf != null) {
                this.zzkug.zzkuf.onFailure(this.zzkua.getException());
            }
        }
    }
}
