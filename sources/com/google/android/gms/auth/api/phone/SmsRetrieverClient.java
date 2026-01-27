package com.google.android.gms.auth.api.phone;

import android.app.Activity;
import android.content.Context;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.internal.zzcz;
import com.google.android.gms.common.api.internal.zzg;
import com.google.android.gms.internal.zzawr;
import com.google.android.gms.tasks.Task;

/* loaded from: classes.dex */
public abstract class SmsRetrieverClient extends GoogleApi<Api.ApiOptions.NoOptions> implements SmsRetrieverApi {
    private static final Api<Api.ApiOptions.NoOptions> API;
    private static final Api.zzf<zzawr> zzebf;
    private static final Api.zza<zzawr, Api.ApiOptions.NoOptions> zzebg;

    static {
        Api.zzf<zzawr> zzf = new Api.zzf<>();
        zzebf = zzf;
        zza zza = new zza();
        zzebg = zza;
        API = new Api<>("SmsRetriever.API", zza, zzf);
    }

    public SmsRetrieverClient(Activity activity) {
        super(activity, (Api<Api.ApiOptions>) API, (Api.ApiOptions) null, (zzcz) new zzg());
    }

    public SmsRetrieverClient(Context context) {
        super(context, API, (Api.ApiOptions) null, new zzg());
    }

    @Override // com.google.android.gms.auth.api.phone.SmsRetrieverApi
    public abstract Task<Void> startSmsRetriever();
}
