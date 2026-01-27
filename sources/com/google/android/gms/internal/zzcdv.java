package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbg;

/* loaded from: classes.dex */
public final class zzcdv extends zzbfm {
    public static final Parcelable.Creator<zzcdv> CREATOR = new zzcdw();
    private String packageName;
    private int uid;

    public zzcdv(int i, String str) {
        this.uid = i;
        this.packageName = str;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj != null && (obj instanceof zzcdv)) {
            zzcdv zzcdv = (zzcdv) obj;
            if (zzcdv.uid == this.uid && zzbg.equal(zzcdv.packageName, this.packageName)) {
                return true;
            }
        }
        return false;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return this.uid;
    }

    @Override // java.lang.Object
    public final String toString() {
        return String.format("%d:%s", Integer.valueOf(this.uid), this.packageName);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.uid);
        zzbfp.zza(parcel, 2, this.packageName, false);
        zzbfp.zzai(parcel, zze);
    }
}
