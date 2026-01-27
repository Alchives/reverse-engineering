package com.google.android.gms.internal;

import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzben extends zzbel {
    private /* synthetic */ zzbem zzfkg;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzben(zzbem zzbem) {
        super();
        this.zzfkg = zzbem;
    }

    @Override // com.google.android.gms.internal.zzbel, com.google.android.gms.internal.zzbeq
    public final void zzo(Status status) {
        this.zzfkg.setResult((zzbem) status);
    }
}
