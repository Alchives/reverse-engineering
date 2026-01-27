package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzo implements Parcelable.Creator<Device> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Device createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        String str = null;
        String str2 = null;
        String str3 = null;
        String str4 = null;
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i4 = 65535 & readInt;
            if (i4 != 1000) {
                switch (i4) {
                    case 1:
                        str = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 2:
                        str2 = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 3:
                        str3 = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 4:
                        str4 = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 5:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 6:
                        i3 = zzbfn.zzg(parcel, readInt);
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
        return new Device(i, str, str2, str3, str4, i2, i3);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Device[] newArray(int i) {
        return new Device[i];
    }
}
