package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.auth.api.credentials.CredentialRequest;

/* loaded from: classes.dex */
public final class zzawe extends zzeu implements zzawd {
    /* access modifiers changed from: package-private */
    public zzawe(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.auth.api.credentials.internal.ICredentialsService");
    }

    @Override // com.google.android.gms.internal.zzawd
    public final void zza(zzawb zzawb) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzawb);
        zzb(4, zzbe);
    }

    @Override // com.google.android.gms.internal.zzawd
    public final void zza(zzawb zzawb, CredentialRequest credentialRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzawb);
        zzew.zza(zzbe, credentialRequest);
        zzb(1, zzbe);
    }

    @Override // com.google.android.gms.internal.zzawd
    public final void zza(zzawb zzawb, zzavz zzavz) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzawb);
        zzew.zza(zzbe, zzavz);
        zzb(3, zzbe);
    }

    @Override // com.google.android.gms.internal.zzawd
    public final void zza(zzawb zzawb, zzawf zzawf) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzawb);
        zzew.zza(zzbe, zzawf);
        zzb(2, zzbe);
    }
}
