package com.google.android.gms.internal;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.location.Geofence;
import java.util.Locale;

/* loaded from: classes.dex */
public final class zzcfs extends zzbfm implements Geofence {
    public static final Parcelable.Creator<zzcfs> CREATOR = new zzcft();
    private final String zzcrt;
    private final int zziiy;
    private final short zzija;
    private final double zzijb;
    private final double zzijc;
    private final float zzijd;
    private final int zzije;
    private final int zzijf;
    private final long zzimd;

    public zzcfs(String str, int i, short s, double d, double d2, float f, long j, int i2, int i3) {
        if (str == null || str.length() > 100) {
            String valueOf = String.valueOf(str);
            throw new IllegalArgumentException(valueOf.length() != 0 ? "requestId is null or too long: ".concat(valueOf) : new String("requestId is null or too long: "));
        } else if (f <= 0.0f) {
            throw new IllegalArgumentException(new StringBuilder(31).append("invalid radius: ").append(f).toString());
        } else if (d > 90.0d || d < -90.0d) {
            throw new IllegalArgumentException(new StringBuilder(42).append("invalid latitude: ").append(d).toString());
        } else if (d2 > 180.0d || d2 < -180.0d) {
            throw new IllegalArgumentException(new StringBuilder(43).append("invalid longitude: ").append(d2).toString());
        } else {
            int i4 = i & 7;
            if (i4 != 0) {
                this.zzija = s;
                this.zzcrt = str;
                this.zzijb = d;
                this.zzijc = d2;
                this.zzijd = f;
                this.zzimd = j;
                this.zziiy = i4;
                this.zzije = i2;
                this.zzijf = i3;
                return;
            }
            throw new IllegalArgumentException(new StringBuilder(46).append("No supported transition specified: ").append(i).toString());
        }
    }

    public static zzcfs zzp(byte[] bArr) {
        Parcel obtain = Parcel.obtain();
        obtain.unmarshall(bArr, 0, bArr.length);
        obtain.setDataPosition(0);
        zzcfs createFromParcel = CREATOR.createFromParcel(obtain);
        obtain.recycle();
        return createFromParcel;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || !(obj instanceof zzcfs)) {
            return false;
        }
        zzcfs zzcfs = (zzcfs) obj;
        return this.zzijd == zzcfs.zzijd && this.zzijb == zzcfs.zzijb && this.zzijc == zzcfs.zzijc && this.zzija == zzcfs.zzija;
    }

    @Override // com.google.android.gms.location.Geofence
    public final String getRequestId() {
        return this.zzcrt;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        long doubleToLongBits = Double.doubleToLongBits(this.zzijb);
        long doubleToLongBits2 = Double.doubleToLongBits(this.zzijc);
        return ((((((((((int) (doubleToLongBits ^ (doubleToLongBits >>> 32))) + 31) * 31) + ((int) (doubleToLongBits2 ^ (doubleToLongBits2 >>> 32)))) * 31) + Float.floatToIntBits(this.zzijd)) * 31) + this.zzija) * 31) + this.zziiy;
    }

    @Override // java.lang.Object
    public final String toString() {
        Locale locale = Locale.US;
        Object[] objArr = new Object[9];
        objArr[0] = this.zzija != 1 ? null : "CIRCLE";
        objArr[1] = this.zzcrt.replaceAll("\\p{C}", "?");
        objArr[2] = Integer.valueOf(this.zziiy);
        objArr[3] = Double.valueOf(this.zzijb);
        objArr[4] = Double.valueOf(this.zzijc);
        objArr[5] = Float.valueOf(this.zzijd);
        objArr[6] = Integer.valueOf(this.zzije / 1000);
        objArr[7] = Integer.valueOf(this.zzijf);
        objArr[8] = Long.valueOf(this.zzimd);
        return String.format(locale, "Geofence[%s id:%s transitions:%d %.6f, %.6f %.0fm, resp=%ds, dwell=%dms, @%d]", objArr);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, getRequestId(), false);
        zzbfp.zza(parcel, 2, this.zzimd);
        zzbfp.zza(parcel, 3, this.zzija);
        zzbfp.zza(parcel, 4, this.zzijb);
        zzbfp.zza(parcel, 5, this.zzijc);
        zzbfp.zza(parcel, 6, this.zzijd);
        zzbfp.zzc(parcel, 7, this.zziiy);
        zzbfp.zzc(parcel, 8, this.zzije);
        zzbfp.zzc(parcel, 9, this.zzijf);
        zzbfp.zzai(parcel, zze);
    }
}
