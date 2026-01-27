package com.google.android.gms.location;

import android.content.Intent;
import android.location.Location;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public final class LocationResult extends zzbfm implements ReflectedParcelable {
    private final List<Location> zzijv;
    static final List<Location> zziju = Collections.emptyList();
    public static final Parcelable.Creator<LocationResult> CREATOR = new zzx();

    /* access modifiers changed from: package-private */
    public LocationResult(List<Location> list) {
        this.zzijv = list;
    }

    public static LocationResult create(List<Location> list) {
        if (list == null) {
            list = zziju;
        }
        return new LocationResult(list);
    }

    public static LocationResult extractResult(Intent intent) {
        if (!hasResult(intent)) {
            return null;
        }
        return (LocationResult) intent.getExtras().getParcelable("com.google.android.gms.location.EXTRA_LOCATION_RESULT");
    }

    public static boolean hasResult(Intent intent) {
        if (intent == null) {
            return false;
        }
        return intent.hasExtra("com.google.android.gms.location.EXTRA_LOCATION_RESULT");
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (!(obj instanceof LocationResult)) {
            return false;
        }
        LocationResult locationResult = (LocationResult) obj;
        if (locationResult.zzijv.size() != this.zzijv.size()) {
            return false;
        }
        Iterator<Location> it = this.zzijv.iterator();
        for (Location location : locationResult.zzijv) {
            if (it.next().getTime() != location.getTime()) {
                return false;
            }
        }
        return true;
    }

    public final Location getLastLocation() {
        int size = this.zzijv.size();
        if (size == 0) {
            return null;
        }
        return this.zzijv.get(size - 1);
    }

    public final List<Location> getLocations() {
        return this.zzijv;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        int i = 17;
        for (Location location : this.zzijv) {
            long time = location.getTime();
            i = (i * 31) + ((int) (time ^ (time >>> 32)));
        }
        return i;
    }

    @Override // java.lang.Object
    public final String toString() {
        String valueOf = String.valueOf(this.zzijv);
        return new StringBuilder(String.valueOf(valueOf).length() + 27).append("LocationResult[locations: ").append(valueOf).append("]").toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, getLocations(), false);
        zzbfp.zzai(parcel, zze);
    }
}
