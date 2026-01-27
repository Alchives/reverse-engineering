package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes.dex */
public final class zzcft implements Parcelable.Creator<zzcfs> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcfs createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        double d = 0.0d;
        String str = null;
        long j = 0;
        double d2 = 0.0d;
        int i = 0;
        short s = 0;
        float f = 0.0f;
        int i2 = 0;
        int i3 = -1;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            switch (65535 & readInt) {
                case 1:
                    str = zzbfn.zzq(parcel, readInt);
                    break;
                case 2:
                    j = zzbfn.zzi(parcel, readInt);
                    break;
                case 3:
                    s = zzbfn.zzf(parcel, readInt);
                    break;
                case 4:
                    d = zzbfn.zzn(parcel, readInt);
                    break;
                case 5:
                    d2 = zzbfn.zzn(parcel, readInt);
                    break;
                case 6:
                    f = zzbfn.zzl(parcel, readInt);
                    break;
                case 7:
                    i = zzbfn.zzg(parcel, readInt);
                    break;
                case 8:
                    i2 = zzbfn.zzg(parcel, readInt);
                    break;
                case 9:
                    i3 = zzbfn.zzg(parcel, readInt);
                    break;
                default:
                    zzbfn.zzb(parcel, readInt);
                    break;
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzcfs(str, i, s, d, d2, f, j, i2, i3);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcfs[] newArray(int i) {
        return new zzcfs[i];
    }
}
