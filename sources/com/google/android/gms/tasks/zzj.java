package com.google.android.gms.tasks;

/* loaded from: classes.dex */
final class zzj implements Runnable {
    private /* synthetic */ Task zzkua;
    private /* synthetic */ zzi zzkui;

    /* access modifiers changed from: package-private */
    public zzj(zzi zzi, Task task) {
        this.zzkui = zzi;
        this.zzkua = task;
    }

    @Override // java.lang.Runnable
    public final void run() {
        synchronized (zzi.zza(this.zzkui)) {
            if (zzi.zzb(this.zzkui) != null) {
                zzi.zzb(this.zzkui).onSuccess(this.zzkua.getResult());
            }
        }
    }
}
