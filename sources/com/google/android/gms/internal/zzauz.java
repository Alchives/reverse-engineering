package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbq;

/* loaded from: classes.dex */
public final class zzauz extends zzbfm {
    public static final Parcelable.Creator<zzauz> CREATOR = new zzava();
    private String accountType;
    private int zzeck;

    /* access modifiers changed from: package-private */
    public zzauz(int i, String str) {
        this.zzeck = 1;
        this.accountType = (String) zzbq.checkNotNull(str);
    }

    public zzauz(String str) {
        this(1, str);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzeck);
        zzbfp.zza(parcel, 2, this.accountType, false);
        zzbfp.zzai(parcel, zze);
    }
}
