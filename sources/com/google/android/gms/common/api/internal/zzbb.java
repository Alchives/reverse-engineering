package com.google.android.gms.common.api.internal;

import android.os.Bundle;
import com.google.android.gms.common.internal.zzaf;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbb implements zzaf {
    private /* synthetic */ zzba zzfsj;

    /* access modifiers changed from: package-private */
    public zzbb(zzba zzba) {
        this.zzfsj = zzba;
    }

    @Override // com.google.android.gms.common.internal.zzaf
    public final boolean isConnected() {
        return this.zzfsj.isConnected();
    }

    @Override // com.google.android.gms.common.internal.zzaf
    public final Bundle zzafi() {
        return null;
    }
}
