package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.util.Log;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzn;
import com.google.android.gms.location.LocationStatusCodes;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzcfm extends zzcey {
    private zzn<Status> zzilv;

    public zzcfm(zzn<Status> zzn) {
        this.zzilv = zzn;
    }

    private final void zzdx(int i) {
        if (this.zzilv == null) {
            Log.wtf("LocationClientImpl", "onRemoveGeofencesResult called multiple times");
            return;
        }
        this.zzilv.setResult(LocationStatusCodes.zzdw(LocationStatusCodes.zzdv(i)));
        this.zzilv = null;
    }

    @Override // com.google.android.gms.internal.zzcex
    public final void zza(int i, PendingIntent pendingIntent) {
        zzdx(i);
    }

    @Override // com.google.android.gms.internal.zzcex
    public final void zza(int i, String[] strArr) {
        Log.wtf("LocationClientImpl", "Unexpected call to onAddGeofencesResult");
    }

    @Override // com.google.android.gms.internal.zzcex
    public final void zzb(int i, String[] strArr) {
        zzdx(i);
    }
}
