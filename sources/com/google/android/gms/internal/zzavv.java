package com.google.android.gms.internal;

import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzn;

/* loaded from: classes.dex */
final class zzavv extends zzavn {
    private zzn<Status> zzegg;

    /* access modifiers changed from: package-private */
    public zzavv(zzn<Status> zzn) {
        this.zzegg = zzn;
    }

    @Override // com.google.android.gms.internal.zzavn, com.google.android.gms.internal.zzawb
    public final void zze(Status status) {
        this.zzegg.setResult(status);
    }
}
