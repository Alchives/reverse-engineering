package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.location.zze;
import java.util.List;

/* loaded from: classes.dex */
public final class zzcdy implements Parcelable.Creator<zzcdx> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcdx createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        zze zze = zzcdx.zzikw;
        List<zzcdv> list = zzcdx.zzikv;
        String str = null;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i = 65535 & readInt;
            if (i == 1) {
                zze = (zze) zzbfn.zza(parcel, readInt, zze.CREATOR);
            } else if (i == 2) {
                list = zzbfn.zzc(parcel, readInt, zzcdv.CREATOR);
            } else if (i != 3) {
                zzbfn.zzb(parcel, readInt);
            } else {
                str = zzbfn.zzq(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new zzcdx(zze, list, str);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ zzcdx[] newArray(int i) {
        return new zzcdx[i];
    }
}
