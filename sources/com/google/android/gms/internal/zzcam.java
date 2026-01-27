package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.DataSource;

/* loaded from: classes.dex */
public final class zzcam extends zzbfm {
    public static final Parcelable.Creator<zzcam> CREATOR = new zzcan();
    private final int zzeck;
    private final DataSource zzhbr;

    /* access modifiers changed from: package-private */
    public zzcam(int i, DataSource dataSource) {
        this.zzeck = i;
        this.zzhbr = dataSource;
    }

    public final DataSource getDataSource() {
        return this.zzhbr;
    }

    @Override // java.lang.Object
    public final String toString() {
        return String.format("ApplicationUnregistrationRequest{%s}", this.zzhbr);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzhbr, i, false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
