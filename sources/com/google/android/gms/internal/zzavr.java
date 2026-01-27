package com.google.android.gms.internal;

import com.google.android.gms.auth.api.credentials.Credential;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzavr extends zzavn {
    private /* synthetic */ zzavq zzege;

    /* access modifiers changed from: package-private */
    public zzavr(zzavq zzavq) {
        this.zzege = zzavq;
    }

    @Override // com.google.android.gms.internal.zzavn, com.google.android.gms.internal.zzawb
    public final void zza(Status status, Credential credential) {
        this.zzege.setResult((zzavq) new zzavo(status, credential));
    }

    @Override // com.google.android.gms.internal.zzavn, com.google.android.gms.internal.zzawb
    public final void zze(Status status) {
        this.zzege.setResult((zzavq) zzavo.zzf(status));
    }
}
