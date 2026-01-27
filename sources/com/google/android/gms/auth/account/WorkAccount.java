package com.google.android.gms.auth.account;

import android.app.Activity;
import android.content.Context;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.internal.zzaug;
import com.google.android.gms.internal.zzauq;

/* loaded from: classes.dex */
public class WorkAccount {
    public static final Api<Api.ApiOptions.NoOptions> API;
    @Deprecated
    public static final WorkAccountApi WorkAccountApi = new zzaug();
    private static final Api.zzf<zzauq> zzebf;
    private static final Api.zza<zzauq, Api.ApiOptions.NoOptions> zzebg;

    static {
        Api.zzf<zzauq> zzf = new Api.zzf<>();
        zzebf = zzf;
        zzf zzf2 = new zzf();
        zzebg = zzf2;
        API = new Api<>("WorkAccount.API", zzf2, zzf);
    }

    private WorkAccount() {
    }

    public static WorkAccountClient getClient(Activity activity) {
        return new WorkAccountClient(activity);
    }

    public static WorkAccountClient getClient(Context context) {
        return new WorkAccountClient(context);
    }
}
