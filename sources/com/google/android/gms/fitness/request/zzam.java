package com.google.android.gms.fitness.request;

import com.google.android.gms.common.api.internal.zzcl;
import com.google.android.gms.fitness.data.DataPoint;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzam implements zzcl<OnDataPointListener> {
    private /* synthetic */ DataPoint zzhhg;

    /* access modifiers changed from: package-private */
    public zzam(zzal zzal, DataPoint dataPoint) {
        this.zzhhg = dataPoint;
    }

    @Override // com.google.android.gms.common.api.internal.zzcl
    public final void zzahz() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzcl
    public final /* synthetic */ void zzu(OnDataPointListener onDataPointListener) {
        onDataPointListener.onDataPoint(this.zzhhg);
    }
}
