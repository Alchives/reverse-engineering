package com.google.android.gms.location.places;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.common.internal.zzbi;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.util.Arrays;

/* loaded from: classes.dex */
public class PlaceReport extends zzbfm implements ReflectedParcelable {
    public static final Parcelable.Creator<PlaceReport> CREATOR = new zzl();
    private final String mTag;
    private final String zzdrc;
    private int zzeck;
    private final String zzinh;

    /* access modifiers changed from: package-private */
    public PlaceReport(int i, String str, String str2, String str3) {
        this.zzeck = i;
        this.zzinh = str;
        this.mTag = str2;
        this.zzdrc = str3;
    }

    public static PlaceReport create(String str, String str2) {
        zzbq.checkNotNull(str);
        zzbq.zzgm(str2);
        zzbq.zzgm("unknown");
        zzbq.checkArgument(true, "Invalid source");
        return new PlaceReport(1, str, str2, "unknown");
    }

    @Override // java.lang.Object
    public boolean equals(Object obj) {
        if (!(obj instanceof PlaceReport)) {
            return false;
        }
        PlaceReport placeReport = (PlaceReport) obj;
        return zzbg.equal(this.zzinh, placeReport.zzinh) && zzbg.equal(this.mTag, placeReport.mTag) && zzbg.equal(this.zzdrc, placeReport.zzdrc);
    }

    public String getPlaceId() {
        return this.zzinh;
    }

    public String getTag() {
        return this.mTag;
    }

    @Override // java.lang.Object
    public int hashCode() {
        return Arrays.hashCode(new Object[]{this.zzinh, this.mTag, this.zzdrc});
    }

    @Override // java.lang.Object
    public String toString() {
        zzbi zzx = zzbg.zzx(this);
        zzx.zzg("placeId", this.zzinh);
        zzx.zzg("tag", this.mTag);
        if (!"unknown".equals(this.zzdrc)) {
            zzx.zzg("source", this.zzdrc);
        }
        return zzx.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzeck);
        zzbfp.zza(parcel, 2, getPlaceId(), false);
        zzbfp.zza(parcel, 3, getTag(), false);
        zzbfp.zza(parcel, 4, this.zzdrc, false);
        zzbfp.zzai(parcel, zze);
    }
}
