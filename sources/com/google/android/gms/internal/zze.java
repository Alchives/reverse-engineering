package com.google.android.gms.internal;

/* loaded from: classes.dex */
final class zze implements Runnable {
    private /* synthetic */ zzr zzn;
    private /* synthetic */ zzd zzo;

    /* access modifiers changed from: package-private */
    public zze(zzd zzd, zzr zzr) {
        this.zzo = zzd;
        this.zzn = zzr;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            zzd.zza(this.zzo).put(this.zzn);
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
    }
}
