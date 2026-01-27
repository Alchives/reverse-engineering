package com.google.android.gms.dynamic;

import android.os.Bundle;

/* loaded from: classes.dex */
final class zzd implements zzi {
    private /* synthetic */ Bundle zzail;
    private /* synthetic */ zza zzgwh;

    /* access modifiers changed from: package-private */
    public zzd(zza zza, Bundle bundle) {
        this.zzgwh = zza;
        this.zzail = bundle;
    }

    @Override // com.google.android.gms.dynamic.zzi
    public final int getState() {
        return 1;
    }

    @Override // com.google.android.gms.dynamic.zzi
    public final void zzb(LifecycleDelegate lifecycleDelegate) {
        this.zzgwh.zzgwd.onCreate(this.zzail);
    }
}
