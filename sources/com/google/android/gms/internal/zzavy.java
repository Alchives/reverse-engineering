package com.google.android.gms.internal;

import android.content.Context;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import com.google.android.gms.auth.api.Auth;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.internal.zzab;
import com.google.android.gms.common.internal.zzr;

/* loaded from: classes.dex */
public final class zzavy extends zzab<zzawd> {
    private final Auth.AuthCredentialsOptions zzegh;

    public zzavy(Context context, Looper looper, zzr zzr, Auth.AuthCredentialsOptions authCredentialsOptions, GoogleApiClient.ConnectionCallbacks connectionCallbacks, GoogleApiClient.OnConnectionFailedListener onConnectionFailedListener) {
        super(context, looper, 68, zzr, connectionCallbacks, onConnectionFailedListener);
        this.zzegh = authCredentialsOptions;
    }

    @Override // com.google.android.gms.common.internal.zzd
    protected final Bundle zzaap() {
        Auth.AuthCredentialsOptions authCredentialsOptions = this.zzegh;
        return authCredentialsOptions == null ? new Bundle() : authCredentialsOptions.toBundle();
    }

    /* access modifiers changed from: package-private */
    public final Auth.AuthCredentialsOptions zzaax() {
        return this.zzegh;
    }

    @Override // com.google.android.gms.common.internal.zzd
    protected final /* synthetic */ IInterface zzd(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface queryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.auth.api.credentials.internal.ICredentialsService");
        return queryLocalInterface instanceof zzawd ? (zzawd) queryLocalInterface : new zzawe(iBinder);
    }

    @Override // com.google.android.gms.common.internal.zzd
    protected final String zzhi() {
        return "com.google.android.gms.auth.api.credentials.service.START";
    }

    @Override // com.google.android.gms.common.internal.zzd
    protected final String zzhj() {
        return "com.google.android.gms.auth.api.credentials.internal.ICredentialsService";
    }
}
