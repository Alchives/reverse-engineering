package com.google.android.gms.auth.api.accounttransfer;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import com.google.android.gms.internal.zzbfo;
import java.util.HashSet;

/* loaded from: classes.dex */
public final class zzt implements Parcelable.Creator<zzs> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzs createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        HashSet hashSet = new HashSet();
        zzu zzu = null;
        int i = 0;
        String str = null;
        String str2 = null;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            int i3 = 1;
            if (i2 != 1) {
                i3 = 2;
                if (i2 != 2) {
                    i3 = 3;
                    if (i2 != 3) {
                        i3 = 4;
                        if (i2 != 4) {
                            zzbfn.zzb(parcel, readInt);
                        } else {
                            str2 = zzbfn.zzq(parcel, readInt);
                        }
                    } else {
                        str = zzbfn.zzq(parcel, readInt);
                    }
                } else {
                    zzu = (zzu) zzbfn.zza(parcel, readInt, zzu.CREATOR);
                }
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
            hashSet.add(Integer.valueOf(i3));
        }
        if (parcel.dataPosition() == zzd) {
            return new zzs(hashSet, i, zzu, str, str2);
        }
        throw new zzbfo(new StringBuilder(37).append("Overread allowed size end=").append(zzd).toString(), parcel);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzs[] newArray(int i) {
        return new zzs[i];
    }
}
