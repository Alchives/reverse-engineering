package com.google.android.gms.common.api.internal;

import android.app.Dialog;

/* loaded from: classes.dex */
final class zzr extends zzby {
    private /* synthetic */ Dialog zzfor;
    private /* synthetic */ zzq zzfos;

    /* access modifiers changed from: package-private */
    public zzr(zzq zzq, Dialog dialog) {
        this.zzfos = zzq;
        this.zzfor = dialog;
    }

    @Override // com.google.android.gms.common.api.internal.zzby
    public final void zzahg() {
        this.zzfos.zzfoq.zzahd();
        if (this.zzfor.isShowing()) {
            this.zzfor.dismiss();
        }
    }
}
