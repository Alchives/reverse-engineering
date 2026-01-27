package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;

/* loaded from: classes.dex */
public class MapValue extends zzbfm implements ReflectedParcelable {
    public static final Parcelable.Creator<MapValue> CREATOR = new zzw();
    private final int zzeck;
    private final int zzhdi;
    private final float zzhdj;

    public MapValue(int i, float f) {
        this(1, 2, f);
    }

    /* access modifiers changed from: package-private */
    public MapValue(int i, int i2, float f) {
        this.zzeck = i;
        this.zzhdi = i2;
        this.zzhdj = f;
    }

    public final float asFloat() {
        zzbq.zza(this.zzhdi == 2, "Value is not in float format");
        return this.zzhdj;
    }

    @Override // java.lang.Object
    public boolean equals(Object obj) {
        if (this != obj) {
            if (obj instanceof MapValue) {
                MapValue mapValue = (MapValue) obj;
                int i = this.zzhdi;
                if (i == mapValue.zzhdi && (i == 2 ? asFloat() == mapValue.asFloat() : this.zzhdj == mapValue.zzhdj)) {
                }
            }
            return false;
        }
        return true;
    }

    @Override // java.lang.Object
    public int hashCode() {
        return (int) this.zzhdj;
    }

    @Override // java.lang.Object
    public String toString() {
        return this.zzhdi != 2 ? "unknown" : Float.toString(asFloat());
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzhdi);
        zzbfp.zza(parcel, 2, this.zzhdj);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
