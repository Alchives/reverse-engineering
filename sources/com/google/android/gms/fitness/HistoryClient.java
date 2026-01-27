package com.google.android.gms.fitness;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.internal.zzbj;
import com.google.android.gms.fitness.data.DataSet;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.fitness.request.DataDeleteRequest;
import com.google.android.gms.fitness.request.DataReadRequest;
import com.google.android.gms.fitness.request.DataUpdateListenerRegistrationRequest;
import com.google.android.gms.fitness.request.DataUpdateRequest;
import com.google.android.gms.fitness.result.DataReadResponse;
import com.google.android.gms.internal.zzbvv;
import com.google.android.gms.internal.zzbyy;
import com.google.android.gms.tasks.Task;

/* loaded from: classes.dex */
public class HistoryClient extends GoogleApi<FitnessOptions> {
    private static final HistoryApi zzgzl = new zzbyy();

    /* access modifiers changed from: package-private */
    public HistoryClient(Activity activity, FitnessOptions fitnessOptions) {
        super(activity, zzbvv.zzhen, fitnessOptions, GoogleApi.zza.zzfmj);
    }

    /* access modifiers changed from: package-private */
    public HistoryClient(Context context, FitnessOptions fitnessOptions) {
        super(context, zzbvv.zzhen, fitnessOptions, GoogleApi.zza.zzfmj);
    }

    public Task<Void> deleteData(DataDeleteRequest dataDeleteRequest) {
        return zzbj.zzb(zzgzl.deleteData(zzago(), dataDeleteRequest));
    }

    public Task<Void> insertData(DataSet dataSet) {
        return zzbj.zzb(zzgzl.insertData(zzago(), dataSet));
    }

    public Task<DataSet> readDailyTotal(DataType dataType) {
        return zzbj.zza(zzgzl.readDailyTotal(zzago(), dataType), zzj.zzgnw);
    }

    public Task<DataSet> readDailyTotalFromLocalDevice(DataType dataType) {
        return zzbj.zza(zzgzl.readDailyTotalFromLocalDevice(zzago(), dataType), zzk.zzgnw);
    }

    public Task<DataReadResponse> readData(DataReadRequest dataReadRequest) {
        return zzbj.zza(zzgzl.readData(zzago(), dataReadRequest), new DataReadResponse());
    }

    public Task<Void> registerDataUpdateListener(DataUpdateListenerRegistrationRequest dataUpdateListenerRegistrationRequest) {
        return zzbj.zzb(zzgzl.registerDataUpdateListener(zzago(), dataUpdateListenerRegistrationRequest));
    }

    public Task<Void> unregisterDataUpdateListener(PendingIntent pendingIntent) {
        return zzbj.zzb(zzgzl.unregisterDataUpdateListener(zzago(), pendingIntent));
    }

    public Task<Void> updateData(DataUpdateRequest dataUpdateRequest) {
        return zzbj.zzb(zzgzl.updateData(zzago(), dataUpdateRequest));
    }
}
