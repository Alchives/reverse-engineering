package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbq;

/* loaded from: classes.dex */
public final class zzavl extends zzbfm {
    public static final Parcelable.Creator<zzavl> CREATOR = new zzavm();
    private String accountType;
    private int zzeck;
    private PendingIntent zzeev;

    /* access modifiers changed from: package-private */
    public zzavl(int i, String str, PendingIntent pendingIntent) {
        this.zzeck = 1;
        this.accountType = (String) zzbq.checkNotNull(str);
        this.zzeev = (PendingIntent) zzbq.checkNotNull(pendingIntent);
    }

    public zzavl(String str, PendingIntent pendingIntent) {
        this(1, str, pendingIntent);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzeck);
        zzbfp.zza(parcel, 2, this.accountType, false);
        zzbfp.zza(parcel, 3, (Parcelable) this.zzeev, i, false);
        zzbfp.zzai(parcel, zze);
    }
}
