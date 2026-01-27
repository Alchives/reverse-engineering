package com.google.android.gms.common.internal;

import com.google.android.gms.common.ConnectionResult;

/* loaded from: classes.dex */
public final class zzm implements zzj {
    private /* synthetic */ zzd zzfza;

    public zzm(zzd zzd) {
        this.zzfza = zzd;
    }

    @Override // com.google.android.gms.common.internal.zzj
    public final void zzf(ConnectionResult connectionResult) {
        if (connectionResult.isSuccess()) {
            zzd zzd = this.zzfza;
            zzd.zza((zzan) null, zzd.zzakp());
        } else if (this.zzfza.zzfys != null) {
            this.zzfza.zzfys.onConnectionFailed(connectionResult);
        }
    }
}
