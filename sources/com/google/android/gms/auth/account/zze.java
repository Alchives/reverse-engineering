package com.google.android.gms.auth.account;

import android.accounts.Account;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.internal.zzeu;
import com.google.android.gms.internal.zzew;

/* loaded from: classes.dex */
public final class zze extends zzeu implements zzc {
    /* access modifiers changed from: package-private */
    public zze(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.auth.account.IWorkAccountService");
    }

    @Override // com.google.android.gms.auth.account.zzc
    public final void zza(zza zza, Account account) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zza);
        zzew.zza(zzbe, account);
        zzb(3, zzbe);
    }

    @Override // com.google.android.gms.auth.account.zzc
    public final void zza(zza zza, String str) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zza);
        zzbe.writeString(str);
        zzb(2, zzbe);
    }

    @Override // com.google.android.gms.auth.account.zzc
    public final void zzaq(boolean z) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, z);
        zzb(1, zzbe);
    }
}
