package com.google.android.gms.internal;

import com.google.android.gms.common.api.Api;

/* loaded from: classes.dex */
public final class zzbft {
    public static final Api<Api.ApiOptions.NoOptions> API;
    public static final Api.zzf<zzbgb> zzebf;
    private static final Api.zza<zzbgb, Api.ApiOptions.NoOptions> zzebg;
    public static final zzbfv zzgbv = new zzbfw();

    static {
        Api.zzf<zzbgb> zzf = new Api.zzf<>();
        zzebf = zzf;
        zzbfu zzbfu = new zzbfu();
        zzebg = zzbfu;
        API = new Api<>("Common.API", zzbfu, zzf);
    }
}
