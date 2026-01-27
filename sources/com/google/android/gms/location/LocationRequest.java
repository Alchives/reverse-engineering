package com.google.android.gms.location;

import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import androidx.appcompat.widget.ActivityChooserView;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class LocationRequest extends zzbfm implements ReflectedParcelable {
    public static final Parcelable.Creator<LocationRequest> CREATOR = new zzw();
    public static final int PRIORITY_BALANCED_POWER_ACCURACY = 102;
    public static final int PRIORITY_HIGH_ACCURACY = 100;
    public static final int PRIORITY_LOW_POWER = 104;
    public static final int PRIORITY_NO_POWER = 105;
    private int mPriority;
    private boolean zzhhr;
    private int zziiv;
    private long zziiz;
    private long zzijq;
    private long zzijr;
    private float zzijs;
    private long zzijt;

    public LocationRequest() {
        this.mPriority = 102;
        this.zzijq = 3600000;
        this.zzijr = 600000;
        this.zzhhr = false;
        this.zziiz = Long.MAX_VALUE;
        this.zziiv = ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED;
        this.zzijs = 0.0f;
        this.zzijt = 0;
    }

    /* access modifiers changed from: package-private */
    public LocationRequest(int i, long j, long j2, boolean z, long j3, int i2, float f, long j4) {
        this.mPriority = i;
        this.zzijq = j;
        this.zzijr = j2;
        this.zzhhr = z;
        this.zziiz = j3;
        this.zziiv = i2;
        this.zzijs = f;
        this.zzijt = j4;
    }

    public static LocationRequest create() {
        return new LocationRequest();
    }

    private static void zzai(long j) {
        if (j < 0) {
            throw new IllegalArgumentException(new StringBuilder(38).append("invalid interval: ").append(j).toString());
        }
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof LocationRequest)) {
            return false;
        }
        LocationRequest locationRequest = (LocationRequest) obj;
        return this.mPriority == locationRequest.mPriority && this.zzijq == locationRequest.zzijq && this.zzijr == locationRequest.zzijr && this.zzhhr == locationRequest.zzhhr && this.zziiz == locationRequest.zziiz && this.zziiv == locationRequest.zziiv && this.zzijs == locationRequest.zzijs && getMaxWaitTime() == locationRequest.getMaxWaitTime();
    }

    public final long getExpirationTime() {
        return this.zziiz;
    }

    public final long getFastestInterval() {
        return this.zzijr;
    }

    public final long getInterval() {
        return this.zzijq;
    }

    public final long getMaxWaitTime() {
        long j = this.zzijt;
        long j2 = this.zzijq;
        return j < j2 ? j2 : j;
    }

    public final int getNumUpdates() {
        return this.zziiv;
    }

    public final int getPriority() {
        return this.mPriority;
    }

    public final float getSmallestDisplacement() {
        return this.zzijs;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.mPriority), Long.valueOf(this.zzijq), Float.valueOf(this.zzijs), Long.valueOf(this.zzijt)});
    }

    public final boolean isFastestIntervalExplicitlySet() {
        return this.zzhhr;
    }

    public final LocationRequest setExpirationDuration(long j) {
        long elapsedRealtime = SystemClock.elapsedRealtime();
        if (j > Long.MAX_VALUE - elapsedRealtime) {
            this.zziiz = Long.MAX_VALUE;
        } else {
            this.zziiz = j + elapsedRealtime;
        }
        if (this.zziiz < 0) {
            this.zziiz = 0;
        }
        return this;
    }

    public final LocationRequest setExpirationTime(long j) {
        this.zziiz = j;
        if (j < 0) {
            this.zziiz = 0;
        }
        return this;
    }

    public final LocationRequest setFastestInterval(long j) {
        zzai(j);
        this.zzhhr = true;
        this.zzijr = j;
        return this;
    }

    public final LocationRequest setInterval(long j) {
        zzai(j);
        this.zzijq = j;
        if (!this.zzhhr) {
            this.zzijr = (long) (((double) j) / 6.0d);
        }
        return this;
    }

    public final LocationRequest setMaxWaitTime(long j) {
        zzai(j);
        this.zzijt = j;
        return this;
    }

    public final LocationRequest setNumUpdates(int i) {
        if (i > 0) {
            this.zziiv = i;
            return this;
        }
        throw new IllegalArgumentException(new StringBuilder(31).append("invalid numUpdates: ").append(i).toString());
    }

    public final LocationRequest setPriority(int i) {
        if (i == 100 || i == 102 || i == 104 || i == 105) {
            this.mPriority = i;
            return this;
        }
        throw new IllegalArgumentException(new StringBuilder(28).append("invalid quality: ").append(i).toString());
    }

    public final LocationRequest setSmallestDisplacement(float f) {
        if (f >= 0.0f) {
            this.zzijs = f;
            return this;
        }
        throw new IllegalArgumentException(new StringBuilder(37).append("invalid displacement: ").append(f).toString());
    }

    @Override // java.lang.Object
    public final String toString() {
        StringBuilder sb = new StringBuilder();
        StringBuilder append = sb.append("Request[");
        int i = this.mPriority;
        append.append(i != 100 ? i != 102 ? i != 104 ? i != 105 ? "???" : "PRIORITY_NO_POWER" : "PRIORITY_LOW_POWER" : "PRIORITY_BALANCED_POWER_ACCURACY" : "PRIORITY_HIGH_ACCURACY");
        if (this.mPriority != 105) {
            sb.append(" requested=");
            sb.append(this.zzijq).append("ms");
        }
        sb.append(" fastest=");
        sb.append(this.zzijr).append("ms");
        if (this.zzijt > this.zzijq) {
            sb.append(" maxWait=");
            sb.append(this.zzijt).append("ms");
        }
        if (this.zzijs > 0.0f) {
            sb.append(" smallestDisplacement=");
            sb.append(this.zzijs).append("m");
        }
        long j = this.zziiz;
        if (j != Long.MAX_VALUE) {
            sb.append(" expireIn=");
            sb.append(j - SystemClock.elapsedRealtime()).append("ms");
        }
        if (this.zziiv != Integer.MAX_VALUE) {
            sb.append(" num=").append(this.zziiv);
        }
        sb.append(']');
        return sb.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.mPriority);
        zzbfp.zza(parcel, 2, this.zzijq);
        zzbfp.zza(parcel, 3, this.zzijr);
        zzbfp.zza(parcel, 4, this.zzhhr);
        zzbfp.zza(parcel, 5, this.zziiz);
        zzbfp.zzc(parcel, 6, this.zziiv);
        zzbfp.zza(parcel, 7, this.zzijs);
        zzbfp.zza(parcel, 8, this.zzijt);
        zzbfp.zzai(parcel, zze);
    }
}
