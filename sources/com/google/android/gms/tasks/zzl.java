package com.google.android.gms.tasks;

import java.util.ArrayDeque;
import java.util.Queue;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzl<TResult> {
    private final Object mLock = new Object();
    private Queue<zzk<TResult>> zzkuj;
    private boolean zzkuk;

    public final void zza(zzk<TResult> zzk) {
        synchronized (this.mLock) {
            if (this.zzkuj == null) {
                this.zzkuj = new ArrayDeque();
            }
            this.zzkuj.add(zzk);
        }
    }

    public final void zzb(Task<TResult> task) {
        zzk<TResult> poll;
        synchronized (this.mLock) {
            if (this.zzkuj != null && !this.zzkuk) {
                this.zzkuk = true;
                while (true) {
                    synchronized (this.mLock) {
                        poll = this.zzkuj.poll();
                        if (poll == null) {
                            this.zzkuk = false;
                            return;
                        }
                    }
                    poll.onComplete(task);
                }
            }
        }
    }
}
