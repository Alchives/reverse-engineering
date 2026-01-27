package com.google.android.gms.tasks;

import java.util.concurrent.Executor;

/* loaded from: classes.dex */
final class zzc<TResult, TContinuationResult> implements OnFailureListener, OnSuccessListener<TContinuationResult>, zzk<TResult> {
    private final Executor zzkev;
    private final Continuation<TResult, Task<TContinuationResult>> zzkty;
    private final zzn<TContinuationResult> zzktz;

    public zzc(Executor executor, Continuation<TResult, Task<TContinuationResult>> continuation, zzn<TContinuationResult> zzn) {
        this.zzkev = executor;
        this.zzkty = continuation;
        this.zzktz = zzn;
    }

    @Override // com.google.android.gms.tasks.zzk
    public final void cancel() {
        throw new UnsupportedOperationException();
    }

    @Override // com.google.android.gms.tasks.zzk
    public final void onComplete(Task<TResult> task) {
        this.zzkev.execute(new zzd(this, task));
    }

    @Override // com.google.android.gms.tasks.OnFailureListener
    public final void onFailure(Exception exc) {
        this.zzktz.setException(exc);
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public final void onSuccess(TContinuationResult tcontinuationresult) {
        this.zzktz.setResult(tcontinuationresult);
    }
}
