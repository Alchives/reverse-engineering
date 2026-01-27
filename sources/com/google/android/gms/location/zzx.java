package com.google.android.gms.location;

import android.location.Location;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import java.util.List;

/* loaded from: classes.dex */
public final class zzx implements Parcelable.Creator<LocationResult> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationResult createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        List<Location> list = LocationResult.zziju;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            if ((65535 & readInt) != 1) {
                zzbfn.zzb(parcel, readInt);
            } else {
                list = zzbfn.zzc(parcel, readInt, Location.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new LocationResult(list);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationResult[] newArray(int i) {
        return new LocationResult[i];
    }
}
