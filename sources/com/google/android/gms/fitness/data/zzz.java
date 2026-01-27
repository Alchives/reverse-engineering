package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzz implements Parcelable.Creator<RawDataPoint> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ RawDataPoint createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        Value[] valueArr = null;
        long j2 = 0;
        long j3 = 0;
        long j4 = 0;
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i4 = 65535 & readInt;
            if (i4 != 1000) {
                switch (i4) {
                    case 1:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 2:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 3:
                        valueArr = (Value[]) zzbfn.zzb(parcel, readInt, Value.CREATOR);
                        continue;
                    case 4:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 5:
                        i3 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 6:
                        j3 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 7:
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
        return new RawDataPoint(i, j, j2, valueArr, i2, i3, j3, j4);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ RawDataPoint[] newArray(int i) {
        return new RawDataPoint[i];
    }
}
