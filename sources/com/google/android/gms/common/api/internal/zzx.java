package com.google.android.gms.common.api.internal;

import android.os.Bundle;
import com.google.android.gms.common.ConnectionResult;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzx implements zzcd {
    private /* synthetic */ zzv zzfpu;

    private zzx(zzv zzv) {
        this.zzfpu = zzv;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzx(zzv zzv, zzw zzw) {
        this(zzv);
    }

    @Override // com.google.android.gms.common.api.internal.zzcd
    public final void zzc(ConnectionResult connectionResult) {
        this.zzfpu.zzfps.lock();
        try {
            this.zzfpu.zzfpp = connectionResult;
            this.zzfpu.zzahl();
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcd
    public final void zzf(int i, boolean z) {
        this.zzfpu.zzfps.lock();
        try {
            if (!(this.zzfpu.zzfpr) && this.zzfpu.zzfpq != null && this.zzfpu.zzfpq.isSuccess()) {
                this.zzfpu.zzfpr = true;
                this.zzfpu.zzfpk.onConnectionSuspended(i);
            }
            this.zzfpu.zzfpr = false;
            this.zzfpu.zze(i, z);
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcd
    public final void zzj(Bundle bundle) {
        this.zzfpu.zzfps.lock();
        try {
            this.zzfpu.zzi(bundle);
            this.zzfpu.zzfpp = ConnectionResult.zzfkr;
            this.zzfpu.zzahl();
        } finally {
            this.zzfpu.zzfps.unlock();
        }
    }
}
