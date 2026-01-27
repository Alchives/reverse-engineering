package com.google.android.gms.internal;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.location.zzm;
import com.google.android.gms.location.zzn;

/* loaded from: classes.dex */
public final class zzcdz extends zzbfm {
    public static final Parcelable.Creator<zzcdz> CREATOR = new zzcea();
    private int zzikz;
    private zzcdx zzila;
    private zzm zzilb;
    private zzceu zzilc;

    /* access modifiers changed from: package-private */
    public zzcdz(int i, zzcdx zzcdx, IBinder iBinder, IBinder iBinder2) {
        this.zzikz = i;
        this.zzila = zzcdx;
        zzceu zzceu = null;
        this.zzilb = iBinder == null ? null : zzn.zzbc(iBinder);
        if (!(iBinder2 == null || iBinder2 == null)) {
            IInterface queryLocalInterface = iBinder2.queryLocalInterface("com.google.android.gms.location.internal.IFusedLocationProviderCallback");
            zzceu = queryLocalInterface instanceof zzceu ? (zzceu) queryLocalInterface : new zzcew(iBinder2);
        }
        this.zzilc = zzceu;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzikz);
        zzbfp.zza(parcel, 2, (Parcelable) this.zzila, i, false);
        zzm zzm = this.zzilb;
        IBinder iBinder = null;
        zzbfp.zza(parcel, 3, zzm == null ? null : zzm.asBinder(), false);
        zzceu zzceu = this.zzilc;
        if (zzceu != null) {
            iBinder = zzceu.asBinder();
        }
        zzbfp.zza(parcel, 4, iBinder, false);
        zzbfp.zzai(parcel, zze);
    }
}
