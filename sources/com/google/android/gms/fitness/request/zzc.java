package com.google.android.gms.fitness.request;

import com.google.android.gms.common.api.internal.zzcl;

/* loaded from: classes.dex */
final class zzc implements zzcl<BleScanCallback> {
    /* access modifiers changed from: package-private */
    public zzc(zza zza) {
    }

    @Override // com.google.android.gms.common.api.internal.zzcl
    public final void zzahz() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzcl
    public final /* synthetic */ void zzu(BleScanCallback bleScanCallback) {
        bleScanCallback.onScanStopped();
    }
}
