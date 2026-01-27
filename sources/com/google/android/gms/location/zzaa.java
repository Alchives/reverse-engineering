package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzaa implements Parcelable.Creator<zzz> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzz createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        String str = "";
        String str2 = str;
        String str3 = str2;
        int i = 0;
        boolean z = true;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                str2 = zzbfn.zzq(parcel, readInt);
            } else if (i2 == 2) {
                str3 = zzbfn.zzq(parcel, readInt);
            } else if (i2 == 3) {
                i = zzbfn.zzg(parcel, readInt);
            } else if (i2 == 4) {
                z = zzbfn.zzc(parcel, readInt);
            } else if (i2 != 5) {
                zzbfn.zzb(parcel, readInt);
            } else {
                str = zzbfn.zzq(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzz(str, str2, str3, i, z);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzz[] newArray(int i) {
        return new zzz[i];
    }
}
