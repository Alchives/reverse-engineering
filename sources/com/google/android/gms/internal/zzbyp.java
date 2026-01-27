package com.google.android.gms.internal;

import com.google.android.gms.common.api.internal.zzn;
import com.google.android.gms.fitness.result.BleDevicesResult;

/* loaded from: classes.dex */
final class zzbyp extends zzcah {
    private final zzn<BleDevicesResult> zzgbw;

    private zzbyp(zzn<BleDevicesResult> zzn) {
        this.zzgbw = zzn;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzbyp(zzn zzn, zzbyj zzbyj) {
        this(zzn);
    }

    @Override // com.google.android.gms.internal.zzcag
    public final void zza(BleDevicesResult bleDevicesResult) {
        this.zzgbw.setResult(bleDevicesResult);
    }
}
