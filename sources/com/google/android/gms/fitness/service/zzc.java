package com.google.android.gms.fitness.service;

import android.os.RemoteException;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.fitness.data.DataPoint;
import com.google.android.gms.fitness.data.zzt;
import java.util.List;

/* loaded from: classes.dex */
final class zzc implements SensorEventDispatcher {
    private final zzt zzhhj;

    /* access modifiers changed from: package-private */
    public zzc(zzt zzt) {
        this.zzhhj = (zzt) zzbq.checkNotNull(zzt);
    }

    @Override // com.google.android.gms.fitness.service.SensorEventDispatcher
    public final void publish(DataPoint dataPoint) throws RemoteException {
        dataPoint.zzaqj();
        this.zzhhj.zzc(dataPoint);
    }

    @Override // com.google.android.gms.fitness.service.SensorEventDispatcher
    public final void publish(List<DataPoint> list) throws RemoteException {
        for (DataPoint dataPoint : list) {
            publish(dataPoint);
        }
    }
}
