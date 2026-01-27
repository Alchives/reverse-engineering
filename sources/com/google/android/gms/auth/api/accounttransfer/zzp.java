package com.google.android.gms.auth.api.accounttransfer;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.collection.ArrayMap;
import com.google.android.gms.internal.zzaxc;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbgo;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class zzp extends zzaxc {
    public static final Parcelable.Creator<zzp> CREATOR = new zzq();
    private static final ArrayMap<String, zzbgo<?, ?>> zzeef;
    private int zzeck;
    private List<String> zzeeg;
    private List<String> zzeeh;
    private List<String> zzeei;
    private List<String> zzeej;
    private List<String> zzeek;

    static {
        ArrayMap<String, zzbgo<?, ?>> arrayMap = new ArrayMap<>();
        zzeef = arrayMap;
        arrayMap.put("registered", zzbgo.zzm("registered", 2));
        arrayMap.put("in_progress", zzbgo.zzm("in_progress", 3));
        arrayMap.put("success", zzbgo.zzm("success", 4));
        arrayMap.put("failed", zzbgo.zzm("failed", 5));
        arrayMap.put("escrowed", zzbgo.zzm("escrowed", 6));
    }

    public zzp() {
        this.zzeck = 1;
    }

    /* access modifiers changed from: package-private */
    public zzp(int i, List<String> list, List<String> list2, List<String> list3, List<String> list4, List<String> list5) {
        this.zzeck = i;
        this.zzeeg = list;
        this.zzeeh = list2;
        this.zzeei = list3;
        this.zzeej = list4;
        this.zzeek = list5;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, this.zzeck);
        zzbfp.zzb(parcel, 2, this.zzeeg, false);
        zzbfp.zzb(parcel, 3, this.zzeeh, false);
        zzbfp.zzb(parcel, 4, this.zzeei, false);
        zzbfp.zzb(parcel, 5, this.zzeej, false);
        zzbfp.zzb(parcel, 6, this.zzeek, false);
        zzbfp.zzai(parcel, zze);
    }

    @Override // com.google.android.gms.internal.zzbgn
    protected final boolean zza(zzbgo zzbgo) {
        return true;
    }

    @Override // com.google.android.gms.internal.zzbgn
    public final Map<String, zzbgo<?, ?>> zzaav() {
        return zzeef;
    }

    @Override // com.google.android.gms.internal.zzbgn
    protected final Object zzb(zzbgo zzbgo) {
        switch (zzbgo.zzalu()) {
            case 1:
                return Integer.valueOf(this.zzeck);
            case 2:
                return this.zzeeg;
            case 3:
                return this.zzeeh;
            case 4:
                return this.zzeei;
            case 5:
                return this.zzeej;
            case 6:
                return this.zzeek;
            default:
                throw new IllegalStateException(new StringBuilder(37).append("Unknown SafeParcelable id=").append(zzbgo.zzalu()).toString());
        }
    }
}
