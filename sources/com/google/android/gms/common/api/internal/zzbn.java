package com.google.android.gms.common.api.internal;

/* loaded from: classes.dex */
final class zzbn implements zzl {
    private /* synthetic */ zzbm zzfti;

    /* access modifiers changed from: package-private */
    public zzbn(zzbm zzbm) {
        this.zzfti = zzbm;
    }

    @Override // com.google.android.gms.common.api.internal.zzl
    public final void zzbf(boolean z) {
        this.zzfti.mHandler.sendMessage(this.zzfti.mHandler.obtainMessage(1, Boolean.valueOf(z)));
    }
}
