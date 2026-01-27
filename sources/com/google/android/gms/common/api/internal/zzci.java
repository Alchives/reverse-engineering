package com.google.android.gms.common.api.internal;

import android.os.Looper;
import com.google.android.gms.common.internal.zzbq;

/* loaded from: classes.dex */
public final class zzci<L> {
    private final zzcj zzfuj;
    private volatile L zzfuk;
    private final zzck<L> zzful;

    /* access modifiers changed from: package-private */
    public zzci(Looper looper, L l, String str) {
        this.zzfuj = new zzcj(this, looper);
        this.zzfuk = (L) zzbq.checkNotNull(l, "Listener must not be null");
        this.zzful = new zzck<>(l, zzbq.zzgm(str));
    }

    public final void clear() {
        this.zzfuk = null;
    }

    public final void zza(zzcl<? super L> zzcl) {
        zzbq.checkNotNull(zzcl, "Notifier must not be null");
        this.zzfuj.sendMessage(this.zzfuj.obtainMessage(1, zzcl));
    }

    public final boolean zzaek() {
        return this.zzfuk != null;
    }

    public final zzck<L> zzajo() {
        return this.zzful;
    }

    /* access modifiers changed from: package-private */
    public final void zzb(zzcl<? super L> zzcl) {
        Object obj = (L) this.zzfuk;
        if (obj == null) {
            zzcl.zzahz();
            return;
        }
        try {
            zzcl.zzu(obj);
        } catch (RuntimeException e) {
            zzcl.zzahz();
            throw e;
        }
    }
}
