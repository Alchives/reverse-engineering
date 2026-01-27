package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.fitness.result.GoalsResult;

/* loaded from: classes.dex */
final class zzbyx extends zzbxg {
    private /* synthetic */ zzbyw zzhev;

    /* access modifiers changed from: package-private */
    public zzbyx(zzbyw zzbyw) {
        this.zzhev = zzbyw;
    }

    @Override // com.google.android.gms.internal.zzbxf
    public final void zza(GoalsResult goalsResult) throws RemoteException {
        this.zzhev.setResult((zzbyw) goalsResult);
    }
}
