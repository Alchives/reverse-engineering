package com.google.android.gms.dynamic;

import android.os.Bundle;
import java.util.Iterator;

/* loaded from: classes.dex */
final class zzb implements zzo<T> {
    private /* synthetic */ zza zzgwh;

    /* access modifiers changed from: package-private */
    public zzb(zza zza) {
        this.zzgwh = zza;
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    @Override // com.google.android.gms.dynamic.zzo
    public final void zza(LifecycleDelegate lifecycleDelegate) {
        zza.zza(this.zzgwh, lifecycleDelegate);
        Iterator it = zza.zza(this.zzgwh).iterator();
        while (it.hasNext()) {
            ((zzi) it.next()).zzb(zza.zzb(this.zzgwh));
        }
        zza.zza(this.zzgwh).clear();
        zza.zza(this.zzgwh, (Bundle) null);
    }
}
