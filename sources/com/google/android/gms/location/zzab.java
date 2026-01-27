package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzab implements Parcelable.Creator<LocationSettingsRequest> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationSettingsRequest createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        boolean z = false;
        ArrayList arrayList = null;
        zzz zzz = null;
        boolean z2 = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i = 65535 & readInt;
            if (i == 1) {
                arrayList = zzbfn.zzc(parcel, readInt, LocationRequest.CREATOR);
            } else if (i == 2) {
                z = zzbfn.zzc(parcel, readInt);
            } else if (i == 3) {
                z2 = zzbfn.zzc(parcel, readInt);
            } else if (i != 5) {
                zzbfn.zzb(parcel, readInt);
            } else {
                zzz = (zzz) zzbfn.zza(parcel, readInt, zzz.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new LocationSettingsRequest(arrayList, z, z2, zzz);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationSettingsRequest[] newArray(int i) {
        return new LocationSettingsRequest[i];
    }
}
