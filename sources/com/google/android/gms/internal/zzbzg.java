package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.fitness.result.DailyTotalResult;

/* loaded from: classes.dex */
final class zzbzg extends zzbwu {
    private /* synthetic */ zzbzf zzhff;

    /* access modifiers changed from: package-private */
    public zzbzg(zzbzf zzbzf) {
        this.zzhff = zzbzf;
    }

    @Override // com.google.android.gms.internal.zzbwt
    public final void zza(DailyTotalResult dailyTotalResult) throws RemoteException {
        this.zzhff.setResult((zzbzf) dailyTotalResult);
    }
}
