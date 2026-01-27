package com.google.android.gms.internal;

import com.google.android.gms.common.api.internal.zzn;
import com.google.android.gms.fitness.result.SessionStopResult;

/* loaded from: classes.dex */
final class zzcab extends zzbyd {
    private final zzn<SessionStopResult> zzgbw;

    private zzcab(zzn<SessionStopResult> zzn) {
        this.zzgbw = zzn;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzcab(zzn zzn, zzbzu zzbzu) {
        this(zzn);
    }

    @Override // com.google.android.gms.internal.zzbyc
    public final void zza(SessionStopResult sessionStopResult) {
        this.zzgbw.setResult(sessionStopResult);
    }
}
