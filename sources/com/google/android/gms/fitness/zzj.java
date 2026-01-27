package com.google.android.gms.fitness;

import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.internal.zzbo;
import com.google.android.gms.fitness.result.DailyTotalResult;

/* loaded from: classes.dex */
final /* synthetic */ class zzj implements zzbo {
    static final zzbo zzgnw = new zzj();

    private zzj() {
    }

    @Override // com.google.android.gms.common.internal.zzbo
    public final Object zzb(Result result) {
        return ((DailyTotalResult) result).getTotal();
    }
}
