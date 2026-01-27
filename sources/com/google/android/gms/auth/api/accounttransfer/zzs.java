package com.google.android.gms.auth.api.accounttransfer;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzaxc;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbgo;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class zzs extends zzaxc {
    public static final Parcelable.Creator<zzs> CREATOR = new zzt();
    private static final HashMap<String, zzbgo<?, ?>> zzeea;
    private String mPackageName;
    private String zzaym;
    private int zzeck;
    private Set<Integer> zzeeb;
    private zzu zzeel;

    static {
        HashMap<String, zzbgo<?, ?>> hashMap = new HashMap<>();
        zzeea = hashMap;
        hashMap.put("authenticatorInfo", zzbgo.zza("authenticatorInfo", 2, zzu.class));
        hashMap.put("signature", zzbgo.zzl("signature", 3));
        hashMap.put("package", zzbgo.zzl("package", 4));
    }

    public zzs() {
        this.zzeeb = new HashSet(3);
        this.zzeck = 1;
    }

    /* access modifiers changed from: package-private */
    public zzs(Set<Integer> set, int i, zzu zzu, String str, String str2) {
        this.zzeeb = set;
        this.zzeck = i;
        this.zzeel = zzu;
        this.zzaym = str;
        this.mPackageName = str2;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        Set<Integer> set = this.zzeeb;
        if (set.contains(1)) {
            zzbfp.zzc(parcel, 1, this.zzeck);
        }
        if (set.contains(2)) {
            zzbfp.zza(parcel, 2, (Parcelable) this.zzeel, i, true);
        }
        if (set.contains(3)) {
            zzbfp.zza(parcel, 3, this.zzaym, true);
        }
        if (set.contains(4)) {
            zzbfp.zza(parcel, 4, this.mPackageName, true);
        }
        zzbfp.zzai(parcel, zze);
    }

    @Override // com.google.android.gms.internal.zzbgn
    protected final boolean zza(zzbgo zzbgo) {
        return this.zzeeb.contains(Integer.valueOf(zzbgo.zzalu()));
    }

    @Override // com.google.android.gms.internal.zzbgn
    public final /* synthetic */ Map zzaav() {
        return zzeea;
    }

    @Override // com.google.android.gms.internal.zzbgn
    protected final Object zzb(zzbgo zzbgo) {
        int zzalu = zzbgo.zzalu();
        if (zzalu == 1) {
            return Integer.valueOf(this.zzeck);
        }
        if (zzalu == 2) {
            return this.zzeel;
        }
        if (zzalu == 3) {
            return this.zzaym;
        }
        if (zzalu == 4) {
            return this.mPackageName;
        }
        throw new IllegalStateException(new StringBuilder(37).append("Unknown SafeParcelable id=").append(zzbgo.zzalu()).toString());
    }
}
