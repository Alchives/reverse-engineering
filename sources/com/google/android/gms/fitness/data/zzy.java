package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzy implements Parcelable.Creator<RawBucket> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ RawBucket createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        Session session = null;
        long j = 0;
        ArrayList arrayList = null;
        long j2 = 0;
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        boolean z = false;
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
                        session = (Session) zzbfn.zza(parcel, readInt, Session.CREATOR);
                        continue;
                    case 4:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 5:
                        arrayList = zzbfn.zzc(parcel, readInt, RawDataSet.CREATOR);
                        continue;
                    case 6:
                        i3 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 7:
                        z = zzbfn.zzc(parcel, readInt);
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
        return new RawBucket(i, j, j2, session, i2, arrayList, i3, z);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ RawBucket[] newArray(int i) {
        return new RawBucket[i];
    }
}
