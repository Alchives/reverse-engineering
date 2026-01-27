package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class zzbef extends zzbfm {
    public static final Parcelable.Creator<zzbef> CREATOR = new zzbeg();
    private boolean zzfju;
    private long zzfjv;
    private long zzfjw;

    public zzbef(boolean z, long j, long j2) {
        this.zzfju = z;
        this.zzfjv = j;
        this.zzfjw = j2;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof zzbef) {
            zzbef zzbef = (zzbef) obj;
            if (this.zzfju == zzbef.zzfju && this.zzfjv == zzbef.zzfjv && this.zzfjw == zzbef.zzfjw) {
                return true;
            }
        }
        return false;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Boolean.valueOf(this.zzfju), Long.valueOf(this.zzfjv), Long.valueOf(this.zzfjw)});
    }

    @Override // java.lang.Object
    public final String toString() {
        return "CollectForDebugParcelable[skipPersistentStorage: " + this.zzfju + ",collectForDebugStartTimeMillis: " + this.zzfjv + ",collectForDebugExpiryTimeMillis: " + this.zzfjw + "]";
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, this.zzfju);
        zzbfp.zza(parcel, 2, this.zzfjw);
        zzbfp.zza(parcel, 3, this.zzfjv);
        zzbfp.zzai(parcel, zze);
    }
}
