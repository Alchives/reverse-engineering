package com.google.android.gms.internal;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.zzab;
import com.google.android.gms.common.internal.zzr;
import com.google.android.gms.common.util.zzi;
import com.google.android.gms.fitness.zzh;
import java.util.Set;

/* loaded from: classes.dex */
public abstract class zzbvc<T extends IInterface> extends zzab<T> {
    /* access modifiers changed from: protected */
    public zzbvc(Context context, Looper looper, int i, GoogleApiClient.ConnectionCallbacks connectionCallbacks, GoogleApiClient.OnConnectionFailedListener onConnectionFailedListener, zzr zzr) {
        super(context, looper, i, zzr, connectionCallbacks, onConnectionFailedListener);
    }

    @Override // com.google.android.gms.common.internal.zzd, com.google.android.gms.common.api.Api.zze
    public final boolean zzaay() {
        return !zzi.zzcs(getContext());
    }

    @Override // com.google.android.gms.common.internal.zzd
    public final boolean zzako() {
        return true;
    }

    @Override // com.google.android.gms.common.internal.zzab
    protected final Set<Scope> zzb(Set<Scope> set) {
        return zzh.zzi(set);
    }

    @Override // com.google.android.gms.common.internal.zzd
    public abstract T zzd(IBinder iBinder);

    @Override // com.google.android.gms.common.internal.zzd
    public abstract String zzhi();

    @Override // com.google.android.gms.common.internal.zzd
    public abstract String zzhj();
}
