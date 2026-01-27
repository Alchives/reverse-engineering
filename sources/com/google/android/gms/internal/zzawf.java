package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.auth.api.credentials.Credential;

/* loaded from: classes.dex */
public final class zzawf extends zzbfm {
    public static final Parcelable.Creator<zzawf> CREATOR = new zzawg();
    private final Credential zzegc;

    public zzawf(Credential credential) {
        this.zzegc = credential;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzegc, i, false);
        zzbfp.zzai(parcel, zze);
    }
}
