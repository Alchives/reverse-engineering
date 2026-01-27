package com.google.android.gms.internal;

import android.accounts.Account;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzauj extends zzaum {
    private /* synthetic */ zzaui zzect;

    /* access modifiers changed from: package-private */
    public zzauj(zzaui zzaui) {
        this.zzect = zzaui;
    }

    @Override // com.google.android.gms.internal.zzaum, com.google.android.gms.auth.account.zza
    public final void zzd(Account account) {
        this.zzect.setResult((zzaui) new zzaun(account != null ? Status.zzfni : zzaug.zzecr, account));
    }
}
