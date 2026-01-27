package com.google.android.gms.fitness.data;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzai implements Parcelable.Creator<Value> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Value createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        String str = null;
        Bundle bundle = null;
        int[] iArr = null;
        float[] fArr = null;
        byte[] bArr = null;
        int i = 0;
        int i2 = 0;
        boolean z = false;
        float f = 0.0f;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            if (i3 != 1000) {
                switch (i3) {
                    case 1:
                        i2 = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 2:
                        z = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 3:
                        f = zzbfn.zzl(parcel, readInt);
                        continue;
                    case 4:
                        str = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 5:
                        bundle = zzbfn.zzs(parcel, readInt);
                        continue;
                    case 6:
                        iArr = zzbfn.zzw(parcel, readInt);
                        continue;
                    case 7:
                        fArr = zzbfn.zzy(parcel, readInt);
                        continue;
                    case 8:
                        bArr = zzbfn.zzt(parcel, readInt);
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
        return new Value(i, i2, z, f, str, bundle, iArr, fArr, bArr);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Value[] newArray(int i) {
        return new Value[i];
    }
}
