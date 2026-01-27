package com.google.android.gms.fitness;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.internal.zzci;
import com.google.android.gms.common.api.internal.zzcm;
import com.google.android.gms.common.internal.zzbj;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.request.DataSourcesRequest;
import com.google.android.gms.fitness.request.OnDataPointListener;
import com.google.android.gms.fitness.request.SensorRequest;
import com.google.android.gms.internal.zzbwh;
import com.google.android.gms.internal.zzbzp;
import com.google.android.gms.tasks.Task;
import java.util.List;

/* loaded from: classes.dex */
public class SensorsClient extends GoogleApi<FitnessOptions> {
    private static final SensorsApi zzgzn = new zzbzp();

    /* access modifiers changed from: package-private */
    public SensorsClient(Activity activity, FitnessOptions fitnessOptions) {
        super(activity, zzbwh.zzhen, fitnessOptions, GoogleApi.zza.zzfmj);
    }

    /* access modifiers changed from: package-private */
    public SensorsClient(Context context, FitnessOptions fitnessOptions) {
        super(context, zzbwh.zzhen, fitnessOptions, GoogleApi.zza.zzfmj);
    }

    public Task<Void> add(SensorRequest sensorRequest, PendingIntent pendingIntent) {
        return zzbj.zzb(zzgzn.add(zzago(), sensorRequest, pendingIntent));
    }

    public Task<Void> add(SensorRequest sensorRequest, OnDataPointListener onDataPointListener) {
        zzci<L> zza = zza((SensorsClient) onDataPointListener, OnDataPointListener.class.getSimpleName());
        return zza((SensorsClient) new zzo(this, zza, zza, sensorRequest), (zzo) new zzp(this, zza.zzajo(), zza));
    }

    public Task<List<DataSource>> findDataSources(DataSourcesRequest dataSourcesRequest) {
        return zzbj.zza(zzgzn.findDataSources(zzago(), dataSourcesRequest), zzn.zzgnw);
    }

    public Task<Void> remove(PendingIntent pendingIntent) {
        return zzbj.zzb(zzgzn.remove(zzago(), pendingIntent));
    }

    public Task<Boolean> remove(OnDataPointListener onDataPointListener) {
        return zza(zzcm.zzb(onDataPointListener, OnDataPointListener.class.getSimpleName()));
    }
}
