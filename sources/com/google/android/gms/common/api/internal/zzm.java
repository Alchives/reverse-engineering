package com.google.android.gms.common.api.internal;

import android.os.DeadObjectException;
import android.os.RemoteException;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Api.zzb;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.common.internal.zzbz;

/* loaded from: classes.dex */
public abstract class zzm<R extends Result, A extends Api.zzb> extends BasePendingResult<R> implements zzn<R> {
    private final Api<?> zzfin;
    private final Api.zzc<A> zzfok;

    @Deprecated
    protected zzm(Api.zzc<A> zzc, GoogleApiClient googleApiClient) {
        super((GoogleApiClient) zzbq.checkNotNull(googleApiClient, "GoogleApiClient must not be null"));
        this.zzfok = (Api.zzc) zzbq.checkNotNull(zzc);
        this.zzfin = null;
    }

    /* access modifiers changed from: protected */
    public zzm(Api<?> api, GoogleApiClient googleApiClient) {
        super((GoogleApiClient) zzbq.checkNotNull(googleApiClient, "GoogleApiClient must not be null"));
        zzbq.checkNotNull(api, "Api must not be null");
        this.zzfok = (Api.zzc<A>) api.zzagf();
        this.zzfin = api;
    }

    private final void zzc(RemoteException remoteException) {
        zzu(new Status(8, remoteException.getLocalizedMessage(), null));
    }

    /* JADX DEBUG: Multi-variable search result rejected for r0v0, resolved type: com.google.android.gms.common.api.internal.zzm<R extends com.google.android.gms.common.api.Result, A extends com.google.android.gms.common.api.Api$zzb> */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.common.api.internal.zzn
    public /* bridge */ /* synthetic */ void setResult(Object obj) {
        super.setResult((zzm<R, A>) ((Result) obj));
    }

    protected abstract void zza(A a) throws RemoteException;

    public final Api.zzc<A> zzagf() {
        return this.zzfok;
    }

    public final Api<?> zzagl() {
        return this.zzfin;
    }

    public final void zzb(A a) throws DeadObjectException {
        if (a instanceof zzbz) {
            a = zzbz.zzals();
        }
        try {
            zza((zzm<R, A>) a);
        } catch (DeadObjectException e) {
            zzc(e);
            throw e;
        } catch (RemoteException e2) {
            zzc(e2);
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzn
    public final void zzu(Status status) {
        zzbq.checkArgument(!status.isSuccess(), "Failed result must not be success");
        setResult((zzm<R, A>) zzb(status));
    }
}
