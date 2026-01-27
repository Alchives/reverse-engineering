package com.google.android.gms.fitness.request;

import android.app.PendingIntent;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSource;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.internal.zzbfn;
import com.google.android.gms.location.LocationRequest;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzap implements Parcelable.Creator<zzao> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzao createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        DataSource dataSource = null;
        long j2 = 0;
        long j3 = 0;
        long j4 = 0;
        DataType dataType = null;
        IBinder iBinder = null;
        PendingIntent pendingIntent = null;
        ArrayList arrayList = null;
        IBinder iBinder2 = null;
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i5 = 65535 & readInt;
            if (i5 != 1000) {
                switch (i5) {
                    case 1:
                        dataSource = (DataSource) zzbfn.zza(parcel, readInt, DataSource.CREATOR);
                        continue;
                    case 2:
                        dataType = (DataType) zzbfn.zza(parcel, readInt, DataType.CREATOR);
                        continue;
                    case 3:
                        iBinder = zzbfn.zzr(parcel, readInt);
                        continue;
                    case 4:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 5:
                        i3 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 6:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 7:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 8:
                        pendingIntent = (PendingIntent) zzbfn.zza(parcel, readInt, PendingIntent.CREATOR);
                        continue;
                    case 9:
                        j3 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 10:
                        i4 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 11:
                        arrayList = zzbfn.zzc(parcel, readInt, LocationRequest.CREATOR);
                        continue;
                    case 12:
                        j4 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 13:
                        iBinder2 = zzbfn.zzr(parcel, readInt);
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
        return new zzao(i, dataSource, dataType, iBinder, i2, i3, j, j2, pendingIntent, j3, i4, arrayList, j4, iBinder2);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzao[] newArray(int i) {
        return new zzao[i];
    }
}
