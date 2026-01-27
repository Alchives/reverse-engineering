package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzad implements Parcelable.Creator<Session> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Session createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        String str = null;
        long j2 = 0;
        String str2 = null;
        String str3 = null;
        zzb zzb = null;
        Long l = null;
        int i = 0;
        int i2 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            if (i3 == 1) {
                j = zzbfn.zzi(parcel, readInt);
            } else if (i3 == 2) {
                j2 = zzbfn.zzi(parcel, readInt);
            } else if (i3 == 3) {
                str = zzbfn.zzq(parcel, readInt);
            } else if (i3 == 4) {
                str2 = zzbfn.zzq(parcel, readInt);
            } else if (i3 == 5) {
                str3 = zzbfn.zzq(parcel, readInt);
            } else if (i3 == 7) {
                i2 = zzbfn.zzg(parcel, readInt);
            } else if (i3 == 8) {
                zzb = (zzb) zzbfn.zza(parcel, readInt, zzb.CREATOR);
            } else if (i3 == 9) {
                l = zzbfn.zzj(parcel, readInt);
            } else if (i3 != 1000) {
                zzbfn.zzb(parcel, readInt);
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new Session(i, j, j2, str, str2, str3, i2, zzb, l);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Session[] newArray(int i) {
        return new Session[i];
    }
}
