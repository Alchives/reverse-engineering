package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.location.LocationRequest;
import java.util.List;

/* loaded from: classes.dex */
public final class zzcfp implements Parcelable.Creator<zzcfo> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcfo createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        List<zzcdv> list = zzcfo.zzikv;
        LocationRequest locationRequest = null;
        String str = null;
        String str2 = null;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i = 65535 & readInt;
            if (i != 1) {
                switch (i) {
                    case 5:
                        list = zzbfn.zzc(parcel, readInt, zzcdv.CREATOR);
                        continue;
                    case 6:
                        str = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 7:
                        z = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 8:
                        z2 = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 9:
                        z3 = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 10:
                        str2 = zzbfn.zzq(parcel, readInt);
                        continue;
                    default:
                        zzbfn.zzb(parcel, readInt);
                        continue;
                }
            } else {
                locationRequest = (LocationRequest) zzbfn.zza(parcel, readInt, LocationRequest.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzcfo(locationRequest, list, str, z, z2, z3, str2);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcfo[] newArray(int i) {
        return new zzcfo[i];
    }
}
