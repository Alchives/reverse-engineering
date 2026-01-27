package com.google.android.gms.dynamic;

/* loaded from: classes.dex */
final class zzg implements zzi {
    private /* synthetic */ zza zzgwh;

    /* access modifiers changed from: package-private */
    public zzg(zza zza) {
        this.zzgwh = zza;
    }

    @Override // com.google.android.gms.dynamic.zzi
    public final int getState() {
        return 4;
    }

    @Override // com.google.android.gms.dynamic.zzi
    public final void zzb(LifecycleDelegate lifecycleDelegate) {
        this.zzgwh.zzgwd.onStart();
    }
}
