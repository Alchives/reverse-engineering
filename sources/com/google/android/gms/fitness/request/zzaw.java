package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzaw implements Parcelable.Creator<SessionReadRequest> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ SessionReadRequest createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        String str = null;
        long j2 = 0;
        String str2 = null;
        ArrayList arrayList = null;
        ArrayList arrayList2 = null;
        ArrayList<String> arrayList3 = null;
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
                        str = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 2:
                        str2 = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 3:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 4:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 5:
                        arrayList = zzbfn.zzc(parcel, readInt, DataType.CREATOR);
                        continue;
                    case 6:
                        arrayList2 = zzbfn.zzc(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 7:
                        z = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 8:
                        z2 = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 9:
                        arrayList3 = zzbfn.zzac(parcel, readInt);
                        continue;
                    case 10:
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
        return new SessionReadRequest(i, str, str2, j, j2, arrayList, arrayList2, z, z2, arrayList3, iBinder);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ SessionReadRequest[] newArray(int i) {
        return new SessionReadRequest[i];
    }
}
