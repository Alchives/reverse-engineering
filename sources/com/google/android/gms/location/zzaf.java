package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzaf implements Parcelable.Creator<zzae> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzae createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = -1;
        long j2 = -1;
        int i = 1;
        int i2 = 1;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            if (i3 == 1) {
                i = zzbfn.zzg(parcel, readInt);
            } else if (i3 == 2) {
                i2 = zzbfn.zzg(parcel, readInt);
            } else if (i3 == 3) {
                j = zzbfn.zzi(parcel, readInt);
            } else if (i3 != 4) {
                zzbfn.zzb(parcel, readInt);
            } else {
                j2 = zzbfn.zzi(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzae(i, i2, j, j2);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzae[] newArray(int i) {
        return new zzae[i];
    }
}
