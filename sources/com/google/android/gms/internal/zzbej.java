package com.google.android.gms.internal;

import android.content.Context;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzg;

/* loaded from: classes.dex */
public final class zzbej extends GoogleApi<Api.ApiOptions.NoOptions> implements zzbee {
    private zzbej(Context context) {
        super(context, zzbdy.API, (Api.ApiOptions) null, new zzg());
    }

    public static zzbee zzca(Context context) {
        return new zzbej(context);
    }

    @Override // com.google.android.gms.internal.zzbee
    public final PendingResult<Status> zza(zzbeh zzbeh) {
        return zzc(new zzbem(zzbeh, zzago()));
    }
}
