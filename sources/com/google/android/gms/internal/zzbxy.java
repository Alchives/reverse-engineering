package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.fitness.result.ListSubscriptionsResult;

/* loaded from: classes.dex */
public final class zzbxy extends zzeu implements zzbxw {
    /* access modifiers changed from: package-private */
    public zzbxy(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.fitness.internal.IListSubscriptionsCallback");
    }

    @Override // com.google.android.gms.internal.zzbxw
    public final void zza(ListSubscriptionsResult listSubscriptionsResult) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, listSubscriptionsResult);
        zzc(1, zzbe);
    }
}
