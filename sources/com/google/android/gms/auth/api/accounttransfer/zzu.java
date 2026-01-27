package com.google.android.gms.auth.api.accounttransfer;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.collection.ArraySet;
import androidx.core.app.NotificationCompat;
import com.google.android.gms.internal.zzaxc;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbgo;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class zzu extends zzaxc {
    public static final Parcelable.Creator<zzu> CREATOR = new zzv();
    private static final HashMap<String, zzbgo<?, ?>> zzeea;
    private int zzcbc;
    private int zzeck;
    private Set<Integer> zzeeb;
    private String zzeem;
    private byte[] zzeen;
    private PendingIntent zzeeo;
    private DeviceMetaData zzeep;

    static {
        HashMap<String, zzbgo<?, ?>> hashMap = new HashMap<>();
        zzeea = hashMap;
        hashMap.put("accountType", zzbgo.zzl("accountType", 2));
        hashMap.put(NotificationCompat.CATEGORY_STATUS, zzbgo.zzj(NotificationCompat.CATEGORY_STATUS, 3));
        hashMap.put("transferBytes", zzbgo.zzn("transferBytes", 4));
    }

    public zzu() {
        this.zzeeb = new ArraySet(3);
        this.zzeck = 1;
    }

    /* access modifiers changed from: package-private */
    public zzu(Set<Integer> set, int i, String str, int i2, byte[] bArr, PendingIntent pendingIntent, DeviceMetaData deviceMetaData) {
        this.zzeeb = set;
        this.zzeck = i;
        this.zzeem = str;
        this.zzcbc = i2;
        this.zzeen = bArr;
        this.zzeeo = pendingIntent;
        this.zzeep = deviceMetaData;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        Set<Integer> set = this.zzeeb;
        if (set.contains(1)) {
            zzbfp.zzc(parcel, 1, this.zzeck);
        }
        if (set.contains(2)) {
            zzbfp.zza(parcel, 2, this.zzeem, true);
        }
        if (set.contains(3)) {
            zzbfp.zzc(parcel, 3, this.zzcbc);
        }
        if (set.contains(4)) {
            zzbfp.zza(parcel, 4, this.zzeen, true);
        }
        if (set.contains(5)) {
            zzbfp.zza(parcel, 5, (Parcelable) this.zzeeo, i, true);
        }
        if (set.contains(6)) {
            zzbfp.zza(parcel, 6, (Parcelable) this.zzeep, i, true);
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
        int i;
        int zzalu = zzbgo.zzalu();
        if (zzalu == 1) {
            i = this.zzeck;
        } else if (zzalu == 2) {
            return this.zzeem;
        } else {
            if (zzalu == 3) {
                i = this.zzcbc;
            } else if (zzalu == 4) {
                return this.zzeen;
            } else {
                throw new IllegalStateException(new StringBuilder(37).append("Unknown SafeParcelable id=").append(zzbgo.zzalu()).toString());
            }
        }
        return Integer.valueOf(i);
    }
}
