package com.google.android.gms.common.internal;

import com.google.android.gms.common.api.Response;
import com.google.android.gms.common.api.Result;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbm implements zzbo<R, T> {
    private /* synthetic */ Response zzgbk;

    /* access modifiers changed from: package-private */
    public zzbm(Response response) {
        this.zzgbk = response;
    }

    @Override // com.google.android.gms.common.internal.zzbo
    public final /* synthetic */ Object zzb(Result result) {
        this.zzgbk.setResult(result);
        return this.zzgbk;
    }
}
