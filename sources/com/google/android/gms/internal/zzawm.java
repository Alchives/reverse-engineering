package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.auth.api.proxy.ProxyRequest;

/* loaded from: classes.dex */
public final class zzawm extends zzeu implements zzawl {
    /* access modifiers changed from: package-private */
    public zzawm(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.auth.api.internal.IAuthService");
    }

    @Override // com.google.android.gms.internal.zzawl
    public final void zza(zzawj zzawj, ProxyRequest proxyRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzawj);
        zzew.zza(zzbe, proxyRequest);
        zzb(1, zzbe);
    }
}
