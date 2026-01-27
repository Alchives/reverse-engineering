package com.google.android.gms.internal;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.internal.zzr;
import com.google.android.gms.fitness.FitnessOptions;

/* loaded from: classes.dex */
public final class zzbwb extends zzbvc<zzbxq> {
    private static Api.zzf<zzbwb> zzebf = new Api.zzf<>();
    public static final Api<Api.ApiOptions.NoOptions> API = new Api<>("Fitness.RECORDING_API", new zzbwd(), zzebf);
    public static final Api<FitnessOptions> zzhen = new Api<>("Fitness.RECORDING_CLIENT", new zzbwf(), zzebf);

    private zzbwb(Context context, Looper looper, zzr zzr, GoogleApiClient.ConnectionCallbacks connectionCallbacks, GoogleApiClient.OnConnectionFailedListener onConnectionFailedListener) {
        super(context, looper, 56, connectionCallbacks, onConnectionFailedListener, zzr);
    }

    @Override // com.google.android.gms.internal.zzbvc, com.google.android.gms.common.internal.zzd
    public final /* synthetic */ IInterface zzd(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface queryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.fitness.internal.IGoogleFitRecordingApi");
        return queryLocalInterface instanceof zzbxq ? (zzbxq) queryLocalInterface : new zzbxr(iBinder);
    }

    @Override // com.google.android.gms.internal.zzbvc, com.google.android.gms.common.internal.zzd
    public final String zzhi() {
        return "com.google.android.gms.fitness.RecordingApi";
    }

    @Override // com.google.android.gms.internal.zzbvc, com.google.android.gms.common.internal.zzd
    public final String zzhj() {
        return "com.google.android.gms.fitness.internal.IGoogleFitRecordingApi";
    }
}
