package com.google.android.gms.common.api.internal;

import com.google.android.gms.internal.zzcxi;
import com.google.android.gms.internal.zzcxq;
import java.lang.ref.WeakReference;

/* loaded from: classes.dex */
final class zzav extends zzcxi {
    private final WeakReference<zzao> zzfrm;

    /* access modifiers changed from: package-private */
    public zzav(zzao zzao) {
        this.zzfrm = new WeakReference<>(zzao);
    }

    @Override // com.google.android.gms.internal.zzcxi, com.google.android.gms.internal.zzcxj
    public final void zzb(zzcxq zzcxq) {
        zzao zzao = this.zzfrm.get();
        if (zzao != null) {
            zzao.zzfqv.zza(new zzaw(this, zzao, zzao, zzcxq));
        }
    }
}
