package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbyf;
import com.google.android.gms.internal.zzbyg;

/* loaded from: classes.dex */
public final class zzbl extends zzbfm {
    public static final Parcelable.Creator<zzbl> CREATOR = new zzbm();
    private final int zzeck;
    private final String zzhga;
    private final zzbyf zzhgc;

    /* access modifiers changed from: package-private */
    public zzbl(int i, String str, IBinder iBinder) {
        this.zzeck = i;
        this.zzhga = str;
        this.zzhgc = zzbyg.zzba(iBinder);
    }

    public zzbl(String str, zzbyf zzbyf) {
        this.zzeck = 5;
        this.zzhga = str;
        this.zzhgc = zzbyf;
    }

    @Override // java.lang.Object
    public final String toString() {
        return String.format("UnclaimBleDeviceRequest{%s}", this.zzhga);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 2, this.zzhga, false);
        zzbyf zzbyf = this.zzhgc;
        zzbfp.zza(parcel, 3, zzbyf == null ? null : zzbyf.asBinder(), false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
