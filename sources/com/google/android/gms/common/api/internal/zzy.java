package com.google.android.gms.common.api.internal;

import android.os.Bundle;
import com.google.android.gms.common.ConnectionResult;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzy implements zzcd {
    private /* synthetic */ zzv zzfpu;

    private zzy(zzv zzv) {
        this.zzfpu = zzv;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzy(zzv zzv, zzw zzw) {
        this(zzv);
    }

    @Override // com.google.android.gms.common.api.internal.zzcd
    public final void zzc(ConnectionResult connectionResult) {
        this.zzfpu.zzfps.lock();
        try {
            this.zzfpu.zzfpq = connectionResult;
            this.zzfpu.zzahl();
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcd
    public final void zzf(int i, boolean z) {
        this.zzfpu.zzfps.lock();
        try {
            if (this.zzfpu.zzfpr) {
                this.zzfpu.zzfpr = false;
                this.zzfpu.zze(i, z);
            } else {
                this.zzfpu.zzfpr = true;
                this.zzfpu.zzfpj.onConnectionSuspended(i);
            }
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcd
    public final void zzj(Bundle bundle) {
        this.zzfpu.zzfps.lock();
        try {
            this.zzfpu.zzfpq = ConnectionResult.zzfkr;
            this.zzfpu.zzahl();
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }
}
