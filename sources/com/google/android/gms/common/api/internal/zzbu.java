package com.google.android.gms.common.api.internal;

import android.util.Log;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.zzan;
import com.google.android.gms.common.internal.zzj;
import java.util.Set;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbu implements zzcy, zzj {
    private final zzh<?> zzfmf;
    private final Api.zze zzfpv;
    final /* synthetic */ zzbm zzfti;
    private zzan zzfrh = null;
    private Set<Scope> zzehs = null;
    private boolean zzftu = false;

    public zzbu(zzbm zzbm, Api.zze zze, zzh<?> zzh) {
        this.zzfti = zzbm;
        this.zzfpv = zze;
        this.zzfmf = zzh;
    }

    /* access modifiers changed from: private */
    public final void zzajg() {
        zzan zzan;
        if (this.zzftu && (zzan = this.zzfrh) != null) {
            this.zzfpv.zza(zzan, this.zzehs);
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcy
    public final void zzb(zzan zzan, Set<Scope> set) {
        if (zzan == null || set == null) {
            Log.wtf("GoogleApiManager", "Received null response from onSignInSuccess", new Exception());
            zzh(new ConnectionResult(4));
            return;
        }
        this.zzfrh = zzan;
        this.zzehs = set;
        zzajg();
    }

    @Override // com.google.android.gms.common.internal.zzj
    public final void zzf(ConnectionResult connectionResult) {
        this.zzfti.mHandler.post(new zzbv(this, connectionResult));
    }

    @Override // com.google.android.gms.common.api.internal.zzcy
    public final void zzh(ConnectionResult connectionResult) {
        ((zzbo) this.zzfti.zzfpy.get(this.zzfmf)).zzh(connectionResult);
    }
}
