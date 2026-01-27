package com.google.android.gms.location;

import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class LocationAvailability extends zzbfm implements ReflectedParcelable {
    public static final Parcelable.Creator<LocationAvailability> CREATOR = new zzv();
    @Deprecated
    private int zzijl;
    @Deprecated
    private int zzijm;
    private long zzijn;
    private int zzijo;
    private zzae[] zzijp;

    /* access modifiers changed from: package-private */
    public LocationAvailability(int i, int i2, int i3, long j, zzae[] zzaeArr) {
        this.zzijo = i;
        this.zzijl = i2;
        this.zzijm = i3;
        this.zzijn = j;
        this.zzijp = zzaeArr;
    }

    public static LocationAvailability extractLocationAvailability(Intent intent) {
        if (!hasLocationAvailability(intent)) {
            return null;
        }
        return (LocationAvailability) intent.getExtras().getParcelable("com.google.android.gms.location.EXTRA_LOCATION_AVAILABILITY");
    }

    public static boolean hasLocationAvailability(Intent intent) {
        if (intent == null) {
            return false;
        }
        return intent.hasExtra("com.google.android.gms.location.EXTRA_LOCATION_AVAILABILITY");
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            LocationAvailability locationAvailability = (LocationAvailability) obj;
            if (this.zzijl == locationAvailability.zzijl && this.zzijm == locationAvailability.zzijm && this.zzijn == locationAvailability.zzijn && this.zzijo == locationAvailability.zzijo && Arrays.equals(this.zzijp, locationAvailability.zzijp)) {
                return true;
            }
        }
        return false;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.zzijo), Integer.valueOf(this.zzijl), Integer.valueOf(this.zzijm), Long.valueOf(this.zzijn), this.zzijp});
    }

    public final boolean isLocationAvailable() {
        return this.zzijo < 1000;
    }

    @Override // java.lang.Object
    public final String toString() {
        return new StringBuilder(48).append("LocationAvailability[isLocationAvailable: ").append(isLocationAvailable()).append("]").toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzijl);
        zzbfp.zzc(parcel, 2, this.zzijm);
        zzbfp.zza(parcel, 3, this.zzijn);
        zzbfp.zzc(parcel, 4, this.zzijo);
        zzbfp.zza(parcel, 5, (Parcelable[]) this.zzijp, i, false);
        zzbfp.zzai(parcel, zze);
    }
}
