package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzk implements Parcelable.Creator<DataSource> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataSource createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        DataType dataType = null;
        String str = null;
        Device device = null;
        zzb zzb = null;
        String str2 = null;
        int[] iArr = null;
        int i = 0;
        int i2 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            if (i3 == 8) {
                iArr = zzbfn.zzw(parcel, readInt);
            } else if (i3 != 1000) {
                switch (i3) {
                    case 1:
                        dataType = (DataType) zzbfn.zza(parcel, readInt, DataType.CREATOR);
                        continue;
                    case 2:
                        str = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 3:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 4:
                        device = (Device) zzbfn.zza(parcel, readInt, Device.CREATOR);
                        continue;
                    case 5:
                        zzb = (zzb) zzbfn.zza(parcel, readInt, zzb.CREATOR);
                        continue;
                    case 6:
                        str2 = zzbfn.zzq(parcel, readInt);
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
        return new DataSource(i, dataType, str, i2, device, zzb, str2, iArr);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataSource[] newArray(int i) {
        return new DataSource[i];
    }
}
