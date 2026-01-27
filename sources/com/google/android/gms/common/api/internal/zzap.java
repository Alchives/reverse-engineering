package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.zzf;

/* loaded from: classes.dex */
final class zzap implements Runnable {
    private /* synthetic */ zzao zzfrl;

    /* access modifiers changed from: package-private */
    public zzap(zzao zzao) {
        this.zzfrl = zzao;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzf.zzce(zzao.zza(this.zzfrl));
    }
}
