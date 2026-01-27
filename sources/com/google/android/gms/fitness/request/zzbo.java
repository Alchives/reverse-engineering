package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzbo implements Parcelable.Creator<zzbn> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzbn createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        DataType dataType = null;
        DataSource dataSource = null;
        IBinder iBinder = null;
        int i = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                dataType = (DataType) zzbfn.zza(parcel, readInt, DataType.CREATOR);
            } else if (i2 == 2) {
                dataSource = (DataSource) zzbfn.zza(parcel, readInt, DataSource.CREATOR);
            } else if (i2 == 3) {
                iBinder = zzbfn.zzr(parcel, readInt);
            } else if (i2 != 1000) {
                zzbfn.zzb(parcel, readInt);
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzbn(i, dataType, dataSource, iBinder);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzbn[] newArray(int i) {
        return new zzbn[i];
    }
}
