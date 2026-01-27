package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;

/* loaded from: classes.dex */
final class zzas extends zzbj {
    private /* synthetic */ ConnectionResult zzfro;
    private /* synthetic */ zzar zzfrp;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzas(zzar zzar, zzbh zzbh, ConnectionResult connectionResult) {
        super(zzbh);
        this.zzfrp = zzar;
        this.zzfro = connectionResult;
    }

    @Override // com.google.android.gms.common.api.internal.zzbj
    public final void zzaib() {
        this.zzfrp.zzfrl.zze(this.zzfro);
    }
}
