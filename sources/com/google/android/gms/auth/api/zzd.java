package com.google.android.gms.auth.api;

import com.google.android.gms.common.api.Api;
import com.google.android.gms.internal.zzawi;

/* loaded from: classes.dex */
public final class zzd {
    public static final Api<zzf> API;
    private static Api.zzf<zzawi> zzedi = new Api.zzf<>();
    private static final Api.zza<zzawi, zzf> zzedj;

    static {
        zze zze = new zze();
        zzedj = zze;
        API = new Api<>("Auth.PROXY_API", zze, zzedi);
    }
}
