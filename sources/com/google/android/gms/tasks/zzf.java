package com.google.android.gms.tasks;

/* loaded from: classes.dex */
final class zzf implements Runnable {
    private /* synthetic */ Task zzkua;
    private /* synthetic */ zze zzkue;

    /* access modifiers changed from: package-private */
    public zzf(zze zze, Task task) {
        this.zzkue = zze;
        this.zzkua = task;
    }

    @Override // java.lang.Runnable
    public final void run() {
        synchronized (this.zzkue.mLock) {
            if (this.zzkue.zzkud != null) {
                this.zzkue.zzkud.onComplete(this.zzkua);
            }
        }
    }
}
