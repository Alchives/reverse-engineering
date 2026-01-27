package com.google.android.gms.internal;

import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public final class zzbuy {
    public static <DP, DT> String zza(DP dp, zzbuv<DP, DT> zzbuv) {
        double d;
        zzbuw<DT> zzaqe = zzbuv.zzaqe();
        if (!zzaqe.zzhe(zzbuv.zzab(dp))) {
            return null;
        }
        DT zzaa = zzbuv.zzaa(dp);
        for (int i = 0; i < zzaqe.zzac(zzaa); i++) {
            String zzg = zzaqe.zzg(zzaa, i);
            if (zzbuv.zzd(dp, i)) {
                double zze = (double) zzaqe.zze(zzaa, i);
                if (zze == 1.0d) {
                    d = (double) zzbuv.zzc(dp, i);
                } else if (zze == 2.0d) {
                    d = zzbuv.zzb(dp, i);
                } else {
                    continue;
                }
                zzbvb zzhn = zzbuz.zzaqs().zzhn(zzg);
                if (!(zzhn == null || zzhn.zzf(d))) {
                    return "Field out of range";
                }
                zzbvb zzz = zzbuz.zzaqs().zzz(zzaqe.zzad(zzaa), zzg);
                if (zzz != null) {
                    long zza = zzbuv.zza(dp, TimeUnit.NANOSECONDS);
                    if (zza == 0) {
                        if (d == 0.0d) {
                            return null;
                        }
                        return "DataPoint out of range";
                    } else if (!zzz.zzf(d / ((double) zza))) {
                        return "DataPoint out of range";
                    }
                } else {
                    continue;
                }
            } else if (!zzaqe.zzf(zzaa, i) && !zzbuz.zzheg.contains(zzg)) {
                return String.valueOf(zzg).concat(" not set");
            }
        }
        return null;
    }
}
