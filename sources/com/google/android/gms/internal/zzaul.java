package com.google.android.gms.internal;

import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzaul extends zzaum {
    private /* synthetic */ zzauk zzecu;

    /* access modifiers changed from: package-private */
    public zzaul(zzauk zzauk) {
        this.zzecu = zzauk;
    }

    @Override // com.google.android.gms.internal.zzaum, com.google.android.gms.auth.account.zza
    public final void zzap(boolean z) {
        this.zzecu.setResult((zzauk) new zzaup(z ? Status.zzfni : zzaug.zzecr));
    }
}
