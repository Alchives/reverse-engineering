package com.google.android.gms.auth.api.signin.internal;

import android.os.RemoteException;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.auth.api.signin.GoogleSignInResult;
import com.google.android.gms.common.api.Status;

/* loaded from: classes.dex */
final class zzg extends zza {
    private /* synthetic */ zzf zzeib;

    /* access modifiers changed from: package-private */
    public zzg(zzf zzf) {
        this.zzeib = zzf;
    }

    @Override // com.google.android.gms.auth.api.signin.internal.zza, com.google.android.gms.auth.api.signin.internal.zzs
    public final void zza(GoogleSignInAccount googleSignInAccount, Status status) throws RemoteException {
        if (googleSignInAccount != null) {
            zzo.zzbr(this.zzeib.val$context).zza(this.zzeib.zzeia, googleSignInAccount);
        }
        this.zzeib.setResult((zzf) new GoogleSignInResult(googleSignInAccount, status));
    }
}
