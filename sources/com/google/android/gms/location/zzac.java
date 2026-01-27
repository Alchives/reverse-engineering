package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzac implements Parcelable.Creator<LocationSettingsResult> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationSettingsResult createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        Status status = null;
        LocationSettingsStates locationSettingsStates = null;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i = 65535 & readInt;
            if (i == 1) {
                status = (Status) zzbfn.zza(parcel, readInt, Status.CREATOR);
            } else if (i != 2) {
                zzbfn.zzb(parcel, readInt);
            } else {
                locationSettingsStates = (LocationSettingsStates) zzbfn.zza(parcel, readInt, LocationSettingsStates.CREATOR);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new LocationSettingsResult(status, locationSettingsStates);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ LocationSettingsResult[] newArray(int i) {
        return new LocationSettingsResult[i];
    }
}
