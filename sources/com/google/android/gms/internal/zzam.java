package com.google.android.gms.internal;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.List;

/* loaded from: classes.dex */
final class zzam {
    final String key;
    final String zza;
    final long zzb;
    final long zzc;
    long zzcb;
    final long zzd;
    final long zze;
    final List<zzl> zzg;

    /* access modifiers changed from: package-private */
    public zzam(String str, zzc zzc) {
        this(str, zzc.zza, zzc.zzb, zzc.zzc, zzc.zzd, zzc.zze, zzc.zzg != null ? zzc.zzg : zzao.zza(zzc.zzf));
        this.zzcb = (long) zzc.data.length;
    }

    private zzam(String str, String str2, long j, long j2, long j3, long j4, List<zzl> list) {
        this.key = str;
        this.zza = "".equals(str2) ? null : str2;
        this.zzb = j;
        this.zzc = j2;
        this.zzd = j3;
        this.zze = j4;
        this.zzg = list;
    }

    /* access modifiers changed from: package-private */
    public static zzam zzc(zzan zzan) throws IOException {
        if (zzal.zzb((InputStream) zzan) == 538247942) {
            return new zzam(zzal.zza(zzan), zzal.zza(zzan), zzal.zzc(zzan), zzal.zzc(zzan), zzal.zzc(zzan), zzal.zzc(zzan), zzal.zzb(zzan));
        }
        throw new IOException();
    }

    /* access modifiers changed from: package-private */
    public final boolean zza(OutputStream outputStream) {
        try {
            zzal.zza(outputStream, 538247942);
            zzal.zza(outputStream, this.key);
            String str = this.zza;
            if (str == null) {
                str = "";
            }
            zzal.zza(outputStream, str);
            zzal.zza(outputStream, this.zzb);
            zzal.zza(outputStream, this.zzc);
            zzal.zza(outputStream, this.zzd);
            zzal.zza(outputStream, this.zze);
            List<zzl> list = this.zzg;
            if (list != null) {
                zzal.zza(outputStream, list.size());
                for (zzl zzl : list) {
                    zzal.zza(outputStream, zzl.getName());
                    zzal.zza(outputStream, zzl.getValue());
                }
            } else {
                zzal.zza(outputStream, 0);
            }
            outputStream.flush();
            return true;
        } catch (IOException e) {
            zzae.zzb("%s", e.toString());
            return false;
        }
    }
}
