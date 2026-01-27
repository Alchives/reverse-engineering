package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSet;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzz implements Parcelable.Creator<DataUpdateRequest> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataUpdateRequest createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        DataSet dataSet = null;
        long j = 0;
        IBinder iBinder = null;
        long j2 = 0;
        int i = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                j = zzbfn.zzi(parcel, readInt);
            } else if (i2 == 2) {
                j2 = zzbfn.zzi(parcel, readInt);
            } else if (i2 == 3) {
                dataSet = (DataSet) zzbfn.zza(parcel, readInt, DataSet.CREATOR);
            } else if (i2 == 4) {
                iBinder = zzbfn.zzr(parcel, readInt);
            } else if (i2 != 1000) {
                zzbfn.zzb(parcel, readInt);
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new DataUpdateRequest(i, j, j2, dataSet, iBinder);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataUpdateRequest[] newArray(int i) {
        return new DataUpdateRequest[i];
    }
}
