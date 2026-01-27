package com.google.android.gms.auth.api.accounttransfer;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.core.app.NotificationCompat;
import com.google.android.gms.internal.zzaxc;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbgo;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public final class zzm extends zzaxc {
    public static final Parcelable.Creator<zzm> CREATOR = new zzn();
    private static final HashMap<String, zzbgo<?, ?>> zzeea;
    private int zzeck;
    private Set<Integer> zzeeb;
    private ArrayList<zzs> zzeec;
    private int zzeed;
    private zzp zzeee;

    static {
        HashMap<String, zzbgo<?, ?>> hashMap = new HashMap<>();
        zzeea = hashMap;
        hashMap.put("authenticatorData", zzbgo.zzb("authenticatorData", 2, zzs.class));
        hashMap.put(NotificationCompat.CATEGORY_PROGRESS, zzbgo.zza(NotificationCompat.CATEGORY_PROGRESS, 4, zzp.class));
    }

    public zzm() {
        this.zzeeb = new HashSet(1);
        this.zzeck = 1;
    }

    /* access modifiers changed from: package-private */
    public zzm(Set<Integer> set, int i, ArrayList<zzs> arrayList, int i2, zzp zzp) {
        this.zzeeb = set;
        this.zzeck = i;
        this.zzeec = arrayList;
        this.zzeed = i2;
        this.zzeee = zzp;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        Set<Integer> set = this.zzeeb;
        if (set.contains(1)) {
            zzbfp.zzc(parcel, 1, this.zzeck);
        }
        if (set.contains(2)) {
            zzbfp.zzc(parcel, 2, this.zzeec, true);
        }
        if (set.contains(3)) {
            zzbfp.zzc(parcel, 3, this.zzeed);
        }
        if (set.contains(4)) {
            zzbfp.zza(parcel, 4, (Parcelable) this.zzeee, i, true);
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
            return this.zzeec;
        }
        if (zzalu == 4) {
            return this.zzeee;
        }
        throw new IllegalStateException(new StringBuilder(37).append("Unknown SafeParcelable id=").append(zzbgo.zzalu()).toString());
    }
}
