package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.chipsea.mode.RoleDataInfo;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbyc;
import com.google.android.gms.internal.zzbyd;
import java.util.Arrays;

/* loaded from: classes.dex */
public final class zzbb extends zzbfm {
    public static final Parcelable.Creator<zzbb> CREATOR = new zzbc();
    private final String mName;
    private final int zzeck;
    private final String zzhdu;
    private final zzbyc zzhic;

    /* access modifiers changed from: package-private */
    public zzbb(int i, String str, String str2, IBinder iBinder) {
        this.zzeck = i;
        this.mName = str;
        this.zzhdu = str2;
        this.zzhic = zzbyd.zzaz(iBinder);
    }

    public zzbb(String str, String str2, zzbyc zzbyc) {
        this.zzeck = 3;
        this.mName = str;
        this.zzhdu = str2;
        this.zzhic = zzbyc;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (obj != this) {
            if (obj instanceof zzbb) {
                zzbb zzbb = (zzbb) obj;
                if (zzbg.equal(this.mName, zzbb.mName) && zzbg.equal(this.zzhdu, zzbb.zzhdu)) {
                }
            }
            return false;
        }
        return true;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.mName, this.zzhdu});
    }

    @Override // java.lang.Object
    public final String toString() {
        return zzbg.zzx(this).zzg(RoleDataInfo.ROLEDATA_NAME_INTENT_FLAG, this.mName).zzg("identifier", this.zzhdu).toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, this.mName, false);
        zzbfp.zza(parcel, 2, this.zzhdu, false);
        zzbyc zzbyc = this.zzhic;
        zzbfp.zza(parcel, 3, zzbyc == null ? null : zzbyc.asBinder(), false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
