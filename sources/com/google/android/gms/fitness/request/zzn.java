package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.fitness.data.Device;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzn implements Parcelable.Creator<DataReadRequest> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataReadRequest createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        ArrayList arrayList = null;
        long j2 = 0;
        long j3 = 0;
        ArrayList arrayList2 = null;
        ArrayList arrayList3 = null;
        ArrayList arrayList4 = null;
        DataSource dataSource = null;
        IBinder iBinder = null;
        ArrayList arrayList5 = null;
        ArrayList<Integer> arrayList6 = null;
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        boolean z = false;
        boolean z2 = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i4 = 65535 & readInt;
            if (i4 == 16) {
                arrayList5 = zzbfn.zzc(parcel, readInt, Device.CREATOR);
            } else if (i4 == 17) {
                arrayList6 = zzbfn.zzab(parcel, readInt);
            } else if (i4 != 1000) {
                switch (i4) {
                    case 1:
                        arrayList = zzbfn.zzc(parcel, readInt, DataType.CREATOR);
                        continue;
                    case 2:
                        arrayList2 = zzbfn.zzc(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 3:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 4:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 5:
                        arrayList3 = zzbfn.zzc(parcel, readInt, DataType.CREATOR);
                        continue;
                    case 6:
                        arrayList4 = zzbfn.zzc(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 7:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 8:
                        j3 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 9:
                        dataSource = (DataSource) zzbfn.zza(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 10:
                        i3 = zzbfn.zzg(parcel, readInt);
                        continue;
                    default:
                        switch (i4) {
                            case 12:
                                z = zzbfn.zzc(parcel, readInt);
                                continue;
                            case 13:
                                z2 = zzbfn.zzc(parcel, readInt);
                                continue;
                            case 14:
                                iBinder = zzbfn.zzr(parcel, readInt);
                                continue;
                            default:
                                zzbfn.zzb(parcel, readInt);
                                continue;
                                continue;
                        }
                }
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new DataReadRequest(i, arrayList, arrayList2, j, j2, arrayList3, arrayList4, i2, j3, dataSource, i3, z, z2, iBinder, arrayList5, arrayList6);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataReadRequest[] newArray(int i) {
        return new DataReadRequest[i];
    }
}
