package com.google.android.gms.common.api.internal;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzbj {
    private final zzbh zzfsv;

    /* access modifiers changed from: protected */
    public zzbj(zzbh zzbh) {
        this.zzfsv = zzbh;
    }

    protected abstract void zzaib();

    public final void zzc(zzbi zzbi) {
        zzbi.zzfps.lock();
        try {
            if (zzbi.zzfsr == this.zzfsv) {
                zzaib();
            }
        } finally {
            zzbi.zzfps.unlock();
        }
    }
}
