package com.google.android.gms.auth.api.signin.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzi extends zza {
    private /* synthetic */ zzh zzeic;

    /* access modifiers changed from: package-private */
    public zzi(zzh zzh) {
        this.zzeic = zzh;
    }

    @Override // com.google.android.gms.auth.api.signin.internal.zza, com.google.android.gms.auth.api.signin.internal.zzs
    public final void zzi(Status status) throws RemoteException {
        this.zzeic.setResult((zzh) status);
    }
}
