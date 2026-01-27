package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.Subscription;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzbk implements Parcelable.Creator<zzbj> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzbj createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        Subscription subscription = null;
        IBinder iBinder = null;
        int i = 0;
        boolean z = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                subscription = (Subscription) zzbfn.zza(parcel, readInt, Subscription.CREATOR);
            } else if (i2 == 2) {
                z = zzbfn.zzc(parcel, readInt);
            } else if (i2 == 3) {
                iBinder = zzbfn.zzr(parcel, readInt);
            } else if (i2 != 1000) {
                zzbfn.zzb(parcel, readInt);
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzbj(i, subscription, z, iBinder);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzbj[] newArray(int i) {
        return new zzbj[i];
    }
}
