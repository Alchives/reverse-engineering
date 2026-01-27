package com.google.android.gms.internal;

import com.google.android.gms.auth.api.proxy.ProxyApi;
import com.google.android.gms.auth.api.proxy.ProxyResponse;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzaxa implements ProxyApi.ProxyResult {
    private Status mStatus;
    private ProxyResponse zzegq;

    public zzaxa(ProxyResponse proxyResponse) {
        this.zzegq = proxyResponse;
        this.mStatus = Status.zzfni;
    }

    public zzaxa(Status status) {
        this.mStatus = status;
    }

    @Override // com.google.android.gms.auth.api.proxy.ProxyApi.ProxyResult
    public final ProxyResponse getResponse() {
        return this.zzegq;
    }

    @Override // com.google.android.gms.common.api.Result
    public final Status getStatus() {
        return this.mStatus;
    }
}
