package com.google.android.gms.auth.api.accounttransfer;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import com.google.android.gms.internal.zzbfo;
import java.util.ArrayList;
import java.util.HashSet;

/* loaded from: classes.dex */
public final class zzn implements Parcelable.Creator<zzm> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzm createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        HashSet hashSet = new HashSet();
        ArrayList arrayList = null;
        int i = 0;
        zzp zzp = null;
        int i2 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            int i4 = 1;
            if (i3 != 1) {
                i4 = 2;
                if (i3 != 2) {
                    i4 = 3;
                    if (i3 != 3) {
                        i4 = 4;
                        if (i3 != 4) {
                            zzbfn.zzb(parcel, readInt);
                        } else {
                            zzp = (zzp) zzbfn.zza(parcel, readInt, zzp.CREATOR);
                        }
                    } else {
                        i2 = zzbfn.zzg(parcel, readInt);
                    }
                } else {
                    arrayList = zzbfn.zzc(parcel, readInt, zzs.CREATOR);
                }
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
            hashSet.add(Integer.valueOf(i4));
        }
        if (parcel.dataPosition() == zzd) {
            return new zzm(hashSet, i, arrayList, i2, zzp);
        }
        throw new zzbfo(new StringBuilder(37).append("Overread allowed size end=").append(zzd).toString(), parcel);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzm[] newArray(int i) {
        return new zzm[i];
    }
}
