package com.google.android.gms.common.internal;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* loaded from: classes.dex */
final class zzaz implements zzay {
    private final IBinder zzalc;

    /* access modifiers changed from: package-private */
    public zzaz(IBinder iBinder) {
        this.zzalc = iBinder;
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.zzalc;
    }

    @Override // com.google.android.gms.common.internal.zzay
    public final void zza(zzaw zzaw, zzz zzz) throws RemoteException {
        Parcel obtain = Parcel.obtain();
        Parcel obtain2 = Parcel.obtain();
        try {
            obtain.writeInterfaceToken("com.google.android.gms.common.internal.IGmsServiceBroker");
            obtain.writeStrongBinder(zzaw.asBinder());
            obtain.writeInt(1);
            zzz.writeToParcel(obtain, 0);
            this.zzalc.transact(46, obtain, obtain2, 0);
            obtain2.readException();
        } finally {
            obtain2.recycle();
            obtain.recycle();
        }
    }
}
