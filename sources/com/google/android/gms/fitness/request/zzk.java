package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.fitness.data.DataSet;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbyf;
import com.google.android.gms.internal.zzbyg;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class zzk extends zzbfm {
    public static final Parcelable.Creator<zzk> CREATOR = new zzl();
    private final int zzeck;
    private final DataSet zzhdx;
    private final zzbyf zzhgc;
    private final boolean zzhgj;

    /* access modifiers changed from: package-private */
    public zzk(int i, DataSet dataSet, IBinder iBinder, boolean z) {
        this.zzeck = i;
        this.zzhdx = dataSet;
        this.zzhgc = zzbyg.zzba(iBinder);
        this.zzhgj = z;
    }

    public zzk(DataSet dataSet, zzbyf zzbyf, boolean z) {
        this.zzeck = 4;
        this.zzhdx = dataSet;
        this.zzhgc = zzbyf;
        this.zzhgj = z;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (obj != this) {
            return (obj instanceof zzk) && zzbg.equal(this.zzhdx, ((zzk) obj).zzhdx);
        }
        return true;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.zzhdx});
    }

    @Override // java.lang.Object
    public final String toString() {
        return zzbg.zzx(this).zzg("dataSet", this.zzhdx).toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzhdx, i, false);
        zzbyf zzbyf = this.zzhgc;
        zzbfp.zza(parcel, 2, zzbyf == null ? null : zzbyf.asBinder(), false);
        zzbfp.zza(parcel, 4, this.zzhgj);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
