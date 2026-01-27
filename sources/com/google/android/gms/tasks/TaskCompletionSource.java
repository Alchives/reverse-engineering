package com.google.android.gms.tasks;

/* loaded from: classes.dex */
public class TaskCompletionSource<TResult> {
    private final zzn<TResult> zzkul = new zzn<>();

    public Task<TResult> getTask() {
        return this.zzkul;
    }

    public void setException(Exception exc) {
        this.zzkul.setException(exc);
    }

    public void setResult(TResult tresult) {
        this.zzkul.setResult(tresult);
    }

    public boolean trySetException(Exception exc) {
        return this.zzkul.trySetException(exc);
    }

    public boolean trySetResult(TResult tresult) {
        return this.zzkul.trySetResult(tresult);
    }
}
