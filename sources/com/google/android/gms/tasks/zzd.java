package com.google.android.gms.tasks;

/* loaded from: classes.dex */
final class zzd implements Runnable {
    private /* synthetic */ Task zzkua;
    private /* synthetic */ zzc zzkuc;

    /* access modifiers changed from: package-private */
    public zzd(zzc zzc, Task task) {
        this.zzkuc = zzc;
        this.zzkua = task;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            Task task = (Task) this.zzkuc.zzkty.then(this.zzkua);
            if (task == null) {
                this.zzkuc.onFailure(new NullPointerException("Continuation returned null"));
                return;
            }
            task.addOnSuccessListener(TaskExecutors.zzkum, this.zzkuc);
            task.addOnFailureListener(TaskExecutors.zzkum, this.zzkuc);
        } catch (RuntimeExecutionException e) {
            if (e.getCause() instanceof Exception) {
                this.zzkuc.zzktz.setException((Exception) e.getCause());
            } else {
                this.zzkuc.zzktz.setException(e);
            }
        } catch (Exception e2) {
            this.zzkuc.zzktz.setException(e2);
        }
    }
}
