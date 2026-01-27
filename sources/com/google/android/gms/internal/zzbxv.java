package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.request.SessionInsertRequest;
import com.google.android.gms.fitness.request.SessionReadRequest;
import com.google.android.gms.fitness.request.zzax;
import com.google.android.gms.fitness.request.zzaz;
import com.google.android.gms.fitness.request.zzbb;
import com.google.android.gms.fitness.request.zzbd;

/* loaded from: classes.dex */
public final class zzbxv extends zzeu implements zzbxu {
    /* access modifiers changed from: package-private */
    public zzbxv(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IGoogleFitSessionsApi");
    }

    @Override // com.google.android.gms.internal.zzbxu
    public final void zza(SessionInsertRequest sessionInsertRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, sessionInsertRequest);
        zzb(3, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxu
    public final void zza(SessionReadRequest sessionReadRequest) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, sessionReadRequest);
        zzb(4, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxu
    public final void zza(zzax zzax) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzax);
        zzb(5, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxu
    public final void zza(zzaz zzaz) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzaz);
        zzb(1, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxu
    public final void zza(zzbb zzbb) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzbb);
        zzb(2, zzbe);
    }

    @Override // com.google.android.gms.internal.zzbxu
    public final void zza(zzbd zzbd) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzbd);
        zzb(6, zzbe);
    }
}
