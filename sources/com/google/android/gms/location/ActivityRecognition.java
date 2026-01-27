package com.google.android.gms.location;

import android.app.Activity;
import android.content.Context;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.internal.zzm;
import com.google.android.gms.internal.zzcdp;
import com.google.android.gms.internal.zzcfk;

/* loaded from: classes.dex */
public class ActivityRecognition {
    public static final Api<Api.ApiOptions.NoOptions> API;
    @Deprecated
    public static final ActivityRecognitionApi ActivityRecognitionApi = new zzcdp();
    public static final String CLIENT_NAME = "activity_recognition";
    private static final Api.zzf<zzcfk> zzebf;
    private static final Api.zza<zzcfk, Api.ApiOptions.NoOptions> zzebg;

    /* loaded from: classes.dex */
    public static abstract class zza<R extends Result> extends zzm<R, zzcfk> {
        public zza(GoogleApiClient googleApiClient) {
            super(ActivityRecognition.API, googleApiClient);
        }

        /* JADX DEBUG: Multi-variable search result rejected for r0v0, resolved type: com.google.android.gms.location.ActivityRecognition$zza<R extends com.google.android.gms.common.api.Result> */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.google.android.gms.common.api.internal.zzm, com.google.android.gms.common.api.internal.zzn
        public final /* bridge */ /* synthetic */ void setResult(Object obj) {
            super.setResult((zza<R>) ((Result) obj));
        }
    }

    static {
        Api.zzf<zzcfk> zzf = new Api.zzf<>();
        zzebf = zzf;
        zza zza2 = new zza();
        zzebg = zza2;
        API = new Api<>("ActivityRecognition.API", zza2, zzf);
    }

    private ActivityRecognition() {
    }

    public static ActivityRecognitionClient getClient(Activity activity) {
        return new ActivityRecognitionClient(activity);
    }

    public static ActivityRecognitionClient getClient(Context context) {
        return new ActivityRecognitionClient(context);
    }
}
