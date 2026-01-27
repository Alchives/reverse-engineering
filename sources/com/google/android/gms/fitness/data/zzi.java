package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzi implements Parcelable.Creator<DataSet> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataSet createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        ArrayList arrayList = new ArrayList();
        DataSource dataSource = null;
        DataType dataType = null;
        ArrayList arrayList2 = null;
        int i = 0;
        boolean z = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                dataSource = (DataSource) zzbfn.zza(parcel, readInt, DataSource.CREATOR);
            } else if (i2 == 2) {
                dataType = (DataType) zzbfn.zza(parcel, readInt, DataType.CREATOR);
            } else if (i2 == 3) {
                zzbfn.zza(parcel, readInt, arrayList, getClass().getClassLoader());
            } else if (i2 == 4) {
                arrayList2 = zzbfn.zzc(parcel, readInt, DataSource.CREATOR);
            } else if (i2 == 5) {
                z = zzbfn.zzc(parcel, readInt);
            } else if (i2 != 1000) {
                zzbfn.zzb(parcel, readInt);
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new DataSet(i, dataSource, dataType, arrayList, arrayList2, z);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataSet[] newArray(int i) {
        return new DataSet[i];
    }
}
