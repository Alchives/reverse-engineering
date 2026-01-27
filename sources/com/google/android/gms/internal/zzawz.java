package com.google.android.gms.internal;

import com.google.android.gms.auth.api.proxy.ProxyResponse;

/* loaded from: classes.dex */
final class zzawz extends zzawh {
    private /* synthetic */ zzawy zzegp;

    /* access modifiers changed from: package-private */
    public zzawz(zzawy zzawy) {
        this.zzegp = zzawy;
    }

    @Override // com.google.android.gms.internal.zzawh, com.google.android.gms.internal.zzawj
    public final void zza(ProxyResponse proxyResponse) {
        this.zzegp.setResult((zzawy) new zzaxa(proxyResponse));
    }
}
