package com.google.android.gms.fitness.result;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzc implements Parcelable.Creator<DataReadResult> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataReadResult createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        Status status = null;
        ArrayList arrayList3 = null;
        ArrayList arrayList4 = null;
        int i = 0;
        int i2 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            if (i3 == 1) {
                zzbfn.zza(parcel, readInt, arrayList, getClass().getClassLoader());
            } else if (i3 == 2) {
                status = (Status) zzbfn.zza(parcel, readInt, Status.CREATOR);
            } else if (i3 == 3) {
                zzbfn.zza(parcel, readInt, arrayList2, getClass().getClassLoader());
            } else if (i3 == 5) {
                i2 = zzbfn.zzg(parcel, readInt);
            } else if (i3 == 6) {
                arrayList3 = zzbfn.zzc(parcel, readInt, DataSource.CREATOR);
            } else if (i3 == 7) {
                arrayList4 = zzbfn.zzc(parcel, readInt, DataType.CREATOR);
            } else if (i3 != 1000) {
                zzbfn.zzb(parcel, readInt);
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new DataReadResult(i, arrayList, status, arrayList2, i2, arrayList3, arrayList4);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataReadResult[] newArray(int i) {
        return new DataReadResult[i];
    }
}
