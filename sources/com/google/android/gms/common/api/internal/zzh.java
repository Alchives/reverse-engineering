package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Api.ApiOptions;
import com.google.android.gms.common.internal.zzbg;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class zzh<O extends Api.ApiOptions> {
    private final Api<O> zzfin;
    private final O zzfme;
    private final boolean zzfnv;
    private final int zzfnw;

    private zzh(Api<O> api) {
        this.zzfnv = true;
        this.zzfin = api;
        this.zzfme = null;
        this.zzfnw = System.identityHashCode(this);
    }

    private zzh(Api<O> api, O o) {
        this.zzfnv = false;
        this.zzfin = api;
        this.zzfme = o;
        this.zzfnw = Arrays.hashCode(new Object[]{api, o});
    }

    public static <O extends Api.ApiOptions> zzh<O> zza(Api<O> api, O o) {
        return new zzh<>(api, o);
    }

    public static <O extends Api.ApiOptions> zzh<O> zzb(Api<O> api) {
        return new zzh<>(api);
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzh)) {
            return false;
        }
        zzh zzh = (zzh) obj;
        return !this.zzfnv && !zzh.zzfnv && zzbg.equal(this.zzfin, zzh.zzfin) && zzbg.equal(this.zzfme, zzh.zzfme);
    }

    public final int hashCode() {
        return this.zzfnw;
    }

    public final String zzagy() {
        return this.zzfin.getName();
    }
}
