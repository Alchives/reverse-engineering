package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;

/* loaded from: classes.dex */
public final class zzbgk extends zzbfm {
    public static final Parcelable.Creator<zzbgk> CREATOR = new zzbgm();
    private int versionCode;
    final String zzgcc;
    final int zzgcd;

    /* access modifiers changed from: package-private */
    public zzbgk(int i, String str, int i2) {
        this.versionCode = i;
        this.zzgcc = str;
        this.zzgcd = i2;
    }

    /* access modifiers changed from: package-private */
    public zzbgk(String str, int i) {
        this.versionCode = 1;
        this.zzgcc = str;
        this.zzgcd = i;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.versionCode);
        zzbfp.zza(parcel, 2, this.zzgcc, false);
        zzbfp.zzc(parcel, 3, this.zzgcd);
        zzbfp.zzai(parcel, zze);
    }
}
