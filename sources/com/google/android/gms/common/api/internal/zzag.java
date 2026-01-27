package com.google.android.gms.common.api.internal;

import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzag implements OnCompleteListener<TResult> {
    private /* synthetic */ TaskCompletionSource zzeos;
    private /* synthetic */ zzae zzfqr;

    /* access modifiers changed from: package-private */
    public zzag(zzae zzae, TaskCompletionSource taskCompletionSource) {
        this.zzfqr = zzae;
        this.zzeos = taskCompletionSource;
    }

    @Override // com.google.android.gms.tasks.OnCompleteListener
    public final void onComplete(Task<TResult> task) {
        this.zzfqr.zzfqp.remove(this.zzeos);
    }
}
