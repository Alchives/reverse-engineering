package com.google.android.gms.fitness.request;

import android.app.PendingIntent;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbyf;
import com.google.android.gms.internal.zzbyg;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class zzbd extends zzbfm {
    public static final Parcelable.Creator<zzbd> CREATOR = new zzbe();
    private final int zzeck;
    private final PendingIntent zzeeo;
    private final zzbyf zzhgc;

    /* access modifiers changed from: package-private */
    public zzbd(int i, PendingIntent pendingIntent, IBinder iBinder) {
        this.zzeck = i;
        this.zzeeo = pendingIntent;
        this.zzhgc = zzbyg.zzba(iBinder);
    }

    public zzbd(PendingIntent pendingIntent, zzbyf zzbyf) {
        this.zzeck = 5;
        this.zzeeo = pendingIntent;
        this.zzhgc = zzbyf;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (this != obj) {
            return (obj instanceof zzbd) && zzbg.equal(this.zzeeo, ((zzbd) obj).zzeeo);
        }
        return true;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.zzeeo});
    }

    @Override // java.lang.Object
    public final String toString() {
        return zzbg.zzx(this).zzg("pendingIntent", this.zzeeo).toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzeeo, i, false);
        zzbyf zzbyf = this.zzhgc;
        zzbfp.zza(parcel, 2, zzbyf == null ? null : zzbyf.asBinder(), false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
