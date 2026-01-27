package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.fitness.data.Session;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzj implements Parcelable.Creator<DataDeleteRequest> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataDeleteRequest createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        ArrayList arrayList = null;
        long j2 = 0;
        ArrayList arrayList2 = null;
        ArrayList arrayList3 = null;
        IBinder iBinder = null;
        int i = 0;
        boolean z = false;
        boolean z2 = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 != 1000) {
                switch (i2) {
                    case 1:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 2:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 3:
                        arrayList = zzbfn.zzc(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 4:
                        arrayList2 = zzbfn.zzc(parcel, readInt, DataType.CREATOR);
                        continue;
                    case 5:
                        arrayList3 = zzbfn.zzc(parcel, readInt, Session.CREATOR);
                        continue;
                    case 6:
                        z = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 7:
                        z2 = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 8:
                        iBinder = zzbfn.zzr(parcel, readInt);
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
        return new DataDeleteRequest(i, j, j2, arrayList, arrayList2, arrayList3, z, z2, iBinder);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ DataDeleteRequest[] newArray(int i) {
        return new DataDeleteRequest[i];
    }
}
