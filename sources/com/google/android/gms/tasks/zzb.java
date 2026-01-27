package com.google.android.gms.tasks;

/* loaded from: classes.dex */
final class zzb implements Runnable {
    private /* synthetic */ Task zzkua;
    private /* synthetic */ zza zzkub;

    /* access modifiers changed from: package-private */
    public zzb(zza zza, Task task) {
        this.zzkub = zza;
        this.zzkua = task;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.zzkub.zzktz.setResult(this.zzkub.zzkty.then(this.zzkua));
        } catch (RuntimeExecutionException e) {
            if (e.getCause() instanceof Exception) {
                this.zzkub.zzktz.setException((Exception) e.getCause());
            } else {
                this.zzkub.zzktz.setException(e);
            }
        } catch (Exception e2) {
            this.zzkub.zzktz.setException(e2);
        }
    }
}
