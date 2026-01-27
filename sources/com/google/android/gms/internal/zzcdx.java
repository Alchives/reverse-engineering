package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.location.zze;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
public final class zzcdx extends zzbfm {
    private String mTag;
    private zze zzikx;
    private List<zzcdv> zziky;
    static final List<zzcdv> zzikv = Collections.emptyList();
    static final zze zzikw = new zze();
    public static final Parcelable.Creator<zzcdx> CREATOR = new zzcdy();

    /* access modifiers changed from: package-private */
    public zzcdx(zze zze, List<zzcdv> list, String str) {
        this.zzikx = zze;
        this.zziky = list;
        this.mTag = str;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (!(obj instanceof zzcdx)) {
            return false;
        }
        zzcdx zzcdx = (zzcdx) obj;
        return zzbg.equal(this.zzikx, zzcdx.zzikx) && zzbg.equal(this.zziky, zzcdx.zziky) && zzbg.equal(this.mTag, zzcdx.mTag);
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return this.zzikx.hashCode();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzikx, i, false);
        zzbfp.zzc(parcel, 2, this.zziky, false);
        zzbfp.zza(parcel, 3, this.mTag, false);
        zzbfp.zzai(parcel, zze);
    }
}
