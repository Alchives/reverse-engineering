package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzh implements Parcelable.Creator<DataPoint> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataPoint createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        DataSource dataSource = null;
        long j = 0;
        Value[] valueArr = null;
        DataSource dataSource2 = null;
        long j2 = 0;
        long j3 = 0;
        long j4 = 0;
        int i = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                dataSource = (DataSource) zzbfn.zza(parcel, readInt, DataSource.CREATOR);
            } else if (i2 != 1000) {
                switch (i2) {
                    case 3:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 4:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 5:
                        valueArr = (Value[]) zzbfn.zzb(parcel, readInt, Value.CREATOR);
                        continue;
                    case 6:
                        dataSource2 = (DataSource) zzbfn.zza(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 7:
                        j3 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 8:
                        j4 = zzbfn.zzi(parcel, readInt);
                        continue;
                    default:
                        zzbfn.zzb(parcel, readInt);
                        continue;
                }
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new DataPoint(i, dataSource, j, j2, valueArr, dataSource2, j3, j4);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataPoint[] newArray(int i) {
        return new DataPoint[i];
    }
}
