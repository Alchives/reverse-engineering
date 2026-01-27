package com.google.android.gms.internal;

import android.net.Uri;
import com.google.android.gms.common.api.Api;

/* loaded from: classes.dex */
public final class zzcue {
    @Deprecated
    private static Api<Api.ApiOptions.NoOptions> API;
    private static final Api.zzf<zzcut> zzebf;
    private static final Api.zza<zzcut, Api.ApiOptions.NoOptions> zzebg;
    @Deprecated
    private static zzcug zzjwx = new zzcus();

    /* JADX WARN: Type inference failed for: r0v1, types: [com.google.android.gms.internal.zzcus, com.google.android.gms.internal.zzcug] */
    static {
        Api.zzf<zzcut> zzf = new Api.zzf<>();
        zzebf = zzf;
        zzcuf zzcuf = new zzcuf();
        zzebg = zzcuf;
        API = new Api<>("Phenotype.API", zzcuf, zzf);
    }

    public static Uri zzks(String str) {
        String valueOf = String.valueOf(Uri.encode(str));
        return Uri.parse(valueOf.length() != 0 ? "content://com.google.android.gms.phenotype/".concat(valueOf) : new String("content://com.google.android.gms.phenotype/"));
    }
}
