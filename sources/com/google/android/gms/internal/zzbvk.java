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
public final class zzbvk extends zzbvc<zzbxk> {
    private static Api.zzf<zzbvk> zzebf = new Api.zzf<>();
    public static final Api<Api.ApiOptions.NoOptions> API = new Api<>("Fitness.CONFIG_API", new zzbvm(), zzebf);
    public static final Api<FitnessOptions> zzhen = new Api<>("Fitness.CONFIG_CLIENT", new zzbvo(), zzebf);

    private zzbvk(Context context, Looper looper, zzr zzr, GoogleApiClient.ConnectionCallbacks connectionCallbacks, GoogleApiClient.OnConnectionFailedListener onConnectionFailedListener) {
        super(context, looper, 60, connectionCallbacks, onConnectionFailedListener, zzr);
    }

    @Override // com.google.android.gms.internal.zzbvc, com.google.android.gms.common.internal.zzd
    public final /* synthetic */ IInterface zzd(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface queryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.fitness.internal.IGoogleFitConfigApi");
        return queryLocalInterface instanceof zzbxk ? (zzbxk) queryLocalInterface : new zzbxl(iBinder);
    }

    @Override // com.google.android.gms.internal.zzbvc, com.google.android.gms.common.internal.zzd
    public final String zzhi() {
        return "com.google.android.gms.fitness.ConfigApi";
    }

    @Override // com.google.android.gms.internal.zzbvc, com.google.android.gms.common.internal.zzd
    public final String zzhj() {
        return "com.google.android.gms.fitness.internal.IGoogleFitConfigApi";
    }
}
