package com.google.android.gms.internal;

import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzn;

/* loaded from: classes.dex */
final class zzcen extends zzcev {
    private final zzn<Status> zzgbw;

    public zzcen(zzn<Status> zzn) {
        this.zzgbw = zzn;
    }

    @Override // com.google.android.gms.internal.zzceu
    public final void zza(zzceo zzceo) {
        this.zzgbw.setResult(zzceo.getStatus());
    }
}
