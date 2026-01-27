package com.google.android.gms.internal;

import android.content.Context;
import android.os.DeadObjectException;
import android.os.RemoteException;
import com.google.android.gms.auth.api.Auth;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.internal.zzm;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzavw<R extends Result> extends zzm<R, zzavy> {
    /* access modifiers changed from: package-private */
    public zzavw(GoogleApiClient googleApiClient) {
        super(Auth.CREDENTIALS_API, googleApiClient);
    }

    /* JADX DEBUG: Multi-variable search result rejected for r0v0, resolved type: com.google.android.gms.internal.zzavw<R extends com.google.android.gms.common.api.Result> */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.common.api.internal.zzm, com.google.android.gms.common.api.internal.zzn
    public final /* bridge */ /* synthetic */ void setResult(Object obj) {
        super.setResult((zzavw<R>) ((Result) obj));
    }

    protected abstract void zza(Context context, zzawd zzawd) throws DeadObjectException, RemoteException;

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzavy zzavy) throws RemoteException {
        zzavy zzavy2 = zzavy;
        zza(zzavy2.getContext(), (zzawd) zzavy2.zzakn());
    }
}
