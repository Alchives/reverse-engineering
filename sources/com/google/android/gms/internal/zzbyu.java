package com.google.android.gms.internal;

import com.google.android.gms.common.api.internal.zzn;
import com.google.android.gms.fitness.result.DataTypeResult;

/* loaded from: classes.dex */
final class zzbyu extends zzbxd {
    private final zzn<DataTypeResult> zzgbw;

    private zzbyu(zzn<DataTypeResult> zzn) {
        this.zzgbw = zzn;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzbyu(zzn zzn, zzbyr zzbyr) {
        this(zzn);
    }

    @Override // com.google.android.gms.internal.zzbxc
    public final void zza(DataTypeResult dataTypeResult) {
        this.zzgbw.setResult(dataTypeResult);
    }
}
