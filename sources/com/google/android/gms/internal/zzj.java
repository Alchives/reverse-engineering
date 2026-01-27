package com.google.android.gms.internal;

import android.os.Handler;
import java.util.concurrent.Executor;

/* loaded from: classes.dex */
final class zzj implements Executor {
    private /* synthetic */ Handler zzw;

    /* access modifiers changed from: package-private */
    public zzj(zzi zzi, Handler handler) {
        this.zzw = handler;
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        this.zzw.post(runnable);
    }
}
