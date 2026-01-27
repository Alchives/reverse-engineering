package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbyf;
import com.google.android.gms.internal.zzbyg;

/* loaded from: classes.dex */
public final class zzbh extends zzbfm {
    public static final Parcelable.Creator<zzbh> CREATOR = new zzbi();
    private final int zzeck;
    private final zzbyf zzhgc;
    private final zzae zzhid;

    /* access modifiers changed from: package-private */
    public zzbh(int i, IBinder iBinder, IBinder iBinder2) {
        zzae zzae;
        this.zzeck = i;
        if (iBinder == null) {
            zzae = null;
        } else {
            IInterface queryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.fitness.request.IBleScanCallback");
            zzae = queryLocalInterface instanceof zzae ? (zzae) queryLocalInterface : new zzag(iBinder);
        }
        this.zzhid = zzae;
        this.zzhgc = zzbyg.zzba(iBinder2);
    }

    public zzbh(BleScanCallback bleScanCallback, zzbyf zzbyf) {
        this(zzd.zzaqt().zzb(bleScanCallback), zzbyf);
    }

    public zzbh(zzae zzae, zzbyf zzbyf) {
        this.zzeck = 3;
        this.zzhid = zzae;
        this.zzhgc = zzbyf;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, this.zzhid.asBinder(), false);
        zzbyf zzbyf = this.zzhgc;
        zzbfp.zza(parcel, 2, zzbyf == null ? null : zzbyf.asBinder(), false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
