package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataType;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbxw;
import com.google.android.gms.internal.zzbxx;

/* loaded from: classes.dex */
public final class zzaj extends zzbfm {
    public static final Parcelable.Creator<zzaj> CREATOR = new zzak();
    private final int zzeck;
    private final DataType zzhbs;
    private final zzbxw zzhhf;

    /* access modifiers changed from: package-private */
    public zzaj(int i, DataType dataType, IBinder iBinder) {
        this.zzeck = i;
        this.zzhbs = dataType;
        this.zzhhf = zzbxx.zzax(iBinder);
    }

    public zzaj(DataType dataType, zzbxw zzbxw) {
        this.zzeck = 3;
        this.zzhbs = dataType;
        this.zzhhf = zzbxw;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzhbs, i, false);
        zzbxw zzbxw = this.zzhhf;
        zzbfp.zza(parcel, 2, zzbxw == null ? null : zzbxw.asBinder(), false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
