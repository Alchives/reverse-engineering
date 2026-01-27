package com.google.android.gms.auth.api.signin.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.auth.api.signin.GoogleSignInOptions;
import com.google.android.gms.internal.zzeu;
import com.google.android.gms.internal.zzew;

/* loaded from: classes.dex */
public final class zzv extends zzeu implements zzu {
    /* access modifiers changed from: package-private */
    public zzv(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.auth.api.signin.internal.ISignInService");
    }

    @Override // com.google.android.gms.auth.api.signin.internal.zzu
    public final void zza(zzs zzs, GoogleSignInOptions googleSignInOptions) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzs);
        zzew.zza(zzbe, googleSignInOptions);
        zzb(101, zzbe);
    }

    @Override // com.google.android.gms.auth.api.signin.internal.zzu
    public final void zzb(zzs zzs, GoogleSignInOptions googleSignInOptions) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzs);
        zzew.zza(zzbe, googleSignInOptions);
        zzb(102, zzbe);
    }

    @Override // com.google.android.gms.auth.api.signin.internal.zzu
    public final void zzc(zzs zzs, GoogleSignInOptions googleSignInOptions) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzs);
        zzew.zza(zzbe, googleSignInOptions);
        zzb(103, zzbe);
    }
}
