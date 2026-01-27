package com.google.android.gms.fitness;

import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.internal.zzbo;
import com.google.android.gms.fitness.result.DataTypeResult;

/* loaded from: classes.dex */
final /* synthetic */ class zze implements zzbo {
    static final zzbo zzgnw = new zze();

    private zze() {
    }

    @Override // com.google.android.gms.common.internal.zzbo
    public final Object zzb(Result result) {
        return ((DataTypeResult) result).getDataType();
    }
}
