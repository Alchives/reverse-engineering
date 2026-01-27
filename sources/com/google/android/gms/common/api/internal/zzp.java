package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.zzbq;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzp {
    private final int zzfon;
    private final ConnectionResult zzfoo;

    /* access modifiers changed from: package-private */
    public zzp(ConnectionResult connectionResult, int i) {
        zzbq.checkNotNull(connectionResult);
        this.zzfoo = connectionResult;
        this.zzfon = i;
    }

    /* access modifiers changed from: package-private */
    public final int zzahe() {
        return this.zzfon;
    }

    /* access modifiers changed from: package-private */
    public final ConnectionResult zzahf() {
        return this.zzfoo;
    }
}
