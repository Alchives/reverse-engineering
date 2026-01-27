package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbr;

/* loaded from: classes.dex */
public final class zzcxo extends zzbfm {
    public static final Parcelable.Creator<zzcxo> CREATOR = new zzcxp();
    private int zzeck;
    private zzbr zzkcb;

    /* access modifiers changed from: package-private */
    public zzcxo(int i, zzbr zzbr) {
        this.zzeck = i;
        this.zzkcb = zzbr;
    }

    public zzcxo(zzbr zzbr) {
        this(1, zzbr);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzeck);
        zzbfp.zza(parcel, 2, (Parcelable) this.zzkcb, i, false);
        zzbfp.zzai(parcel, zze);
    }
}
