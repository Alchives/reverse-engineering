package com.google.android.gms.fitness.request;

import com.google.android.gms.common.api.internal.zzcl;
import com.google.android.gms.fitness.data.BleDevice;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzb implements zzcl<BleScanCallback> {
    private /* synthetic */ BleDevice zzhfx;

    /* access modifiers changed from: package-private */
    public zzb(zza zza, BleDevice bleDevice) {
        this.zzhfx = bleDevice;
    }

    @Override // com.google.android.gms.common.api.internal.zzcl
    public final void zzahz() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzcl
    public final /* synthetic */ void zzu(BleScanCallback bleScanCallback) {
        bleScanCallback.onDeviceFound(this.zzhfx);
    }
}
