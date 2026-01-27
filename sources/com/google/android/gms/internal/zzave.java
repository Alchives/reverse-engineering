package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* loaded from: classes.dex */
public final class zzave extends zzeu implements zzavd {
    /* access modifiers changed from: package-private */
    public zzave(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.auth.api.accounttransfer.internal.IAccountTransferService");
    }

    @Override // com.google.android.gms.internal.zzavd
    public final void zza(zzavb zzavb, zzauz zzauz) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzavb);
        zzew.zza(zzbe, zzauz);
        zzb(7, zzbe);
    }

    @Override // com.google.android.gms.internal.zzavd
    public final void zza(zzavb zzavb, zzavf zzavf) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzavb);
        zzew.zza(zzbe, zzavf);
        zzb(9, zzbe);
    }

    @Override // com.google.android.gms.internal.zzavd
    public final void zza(zzavb zzavb, zzavh zzavh) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzavb);
        zzew.zza(zzbe, zzavh);
        zzb(6, zzbe);
    }

    @Override // com.google.android.gms.internal.zzavd
    public final void zza(zzavb zzavb, zzavj zzavj) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzavb);
        zzew.zza(zzbe, zzavj);
        zzb(5, zzbe);
    }

    @Override // com.google.android.gms.internal.zzavd
    public final void zza(zzavb zzavb, zzavl zzavl) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzavb);
        zzew.zza(zzbe, zzavl);
        zzb(8, zzbe);
    }
}
