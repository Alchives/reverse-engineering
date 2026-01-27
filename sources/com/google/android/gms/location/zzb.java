package com.google.android.gms.location;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzb implements Parcelable.Creator<ActivityRecognitionResult> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ ActivityRecognitionResult createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        long j = 0;
        ArrayList arrayList = null;
        long j2 = 0;
        Bundle bundle = null;
        int i = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 == 1) {
                arrayList = zzbfn.zzc(parcel, readInt, DetectedActivity.CREATOR);
            } else if (i2 == 2) {
                j = zzbfn.zzi(parcel, readInt);
            } else if (i2 == 3) {
                j2 = zzbfn.zzi(parcel, readInt);
            } else if (i2 == 4) {
                i = zzbfn.zzg(parcel, readInt);
            } else if (i2 != 5) {
                zzbfn.zzb(parcel, readInt);
            } else {
                bundle = zzbfn.zzs(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new ActivityRecognitionResult(arrayList, j, j2, i, bundle);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ ActivityRecognitionResult[] newArray(int i) {
        return new ActivityRecognitionResult[i];
    }
}
