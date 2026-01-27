package com.google.android.gms.auth;

import android.accounts.Account;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import com.google.android.gms.internal.zzey;
import java.io.IOException;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzh implements zzj<Bundle> {
    private /* synthetic */ Account zzecd;

    /* access modifiers changed from: package-private */
    public zzh(Account account) {
        this.zzecd = account;
    }

    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // com.google.android.gms.auth.zzj
    public final /* synthetic */ Bundle zzac(IBinder iBinder) throws RemoteException, IOException, GoogleAuthException {
        return (Bundle) zzd.zzp(zzey.zza(iBinder).zza(this.zzecd));
    }
}
