package com.google.android.gms.auth.api.signin.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzk extends zza {
    private /* synthetic */ zzj zzeid;

    /* access modifiers changed from: package-private */
    public zzk(zzj zzj) {
        this.zzeid = zzj;
    }

    @Override // com.google.android.gms.auth.api.signin.internal.zza, com.google.android.gms.auth.api.signin.internal.zzs
    public final void zzj(Status status) throws RemoteException {
        this.zzeid.setResult((zzj) status);
    }
}
