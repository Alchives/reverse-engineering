package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.util.Arrays;
import java.util.Comparator;

/* loaded from: classes.dex */
public class DetectedActivity extends zzbfm {
    public static final int IN_VEHICLE = 0;
    public static final int ON_BICYCLE = 1;
    public static final int ON_FOOT = 2;
    public static final int RUNNING = 8;
    public static final int STILL = 3;
    public static final int TILTING = 5;
    public static final int UNKNOWN = 4;
    public static final int WALKING = 7;
    private int zziip;
    private int zziiq;
    private static Comparator<DetectedActivity> zziim = new zzc();
    private static int[] zziin = {9, 10};
    private static int[] zziio = {0, 1, 2, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 16, 17};
    public static final Parcelable.Creator<DetectedActivity> CREATOR = new zzd();

    public DetectedActivity(int i, int i2) {
        this.zziip = i;
        this.zziiq = i2;
    }

    @Override // java.lang.Object
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            DetectedActivity detectedActivity = (DetectedActivity) obj;
            if (this.zziip == detectedActivity.zziip && this.zziiq == detectedActivity.zziiq) {
                return true;
            }
        }
        return false;
    }

    public int getConfidence() {
        return this.zziiq;
    }

    public int getType() {
        int i = this.zziip;
        if (i > 17) {
            return 4;
        }
        return i;
    }

    @Override // java.lang.Object
    public int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.zziip), Integer.valueOf(this.zziiq)});
    }

    @Override // java.lang.Object
    public String toString() {
        int type = getType();
        String num = type != 0 ? type != 1 ? type != 2 ? type != 3 ? type != 4 ? type != 5 ? type != 7 ? type != 8 ? type != 16 ? type != 17 ? Integer.toString(type) : "IN_RAIL_VEHICLE" : "IN_ROAD_VEHICLE" : "RUNNING" : "WALKING" : "TILTING" : "UNKNOWN" : "STILL" : "ON_FOOT" : "ON_BICYCLE" : "IN_VEHICLE";
        return new StringBuilder(String.valueOf(num).length() + 48).append("DetectedActivity [type=").append(num).append(", confidence=").append(this.zziiq).append("]").toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zziip);
        zzbfp.zzc(parcel, 2, this.zziiq);
        zzbfp.zzai(parcel, zze);
    }
}
