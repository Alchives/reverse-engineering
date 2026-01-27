package com.google.android.gms.internal;

import android.util.Log;
import com.google.android.gms.common.api.internal.zzn;
import com.google.android.gms.fitness.result.DataReadResult;

/* loaded from: classes.dex */
final class zzbzh extends zzbwx {
    private final zzn<DataReadResult> zzgbw;
    private int zzhfg;
    private DataReadResult zzhfh;

    private zzbzh(zzn<DataReadResult> zzn) {
        this.zzhfg = 0;
        this.zzhfh = null;
        this.zzgbw = zzn;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzbzh(zzn zzn, zzbyz zzbyz) {
        this(zzn);
    }

    @Override // com.google.android.gms.internal.zzbww
    public final void zza(DataReadResult dataReadResult) {
        synchronized (this) {
            if (Log.isLoggable("Fitness", 2)) {
                Log.v("Fitness", new StringBuilder(33).append("Received batch result ").append(this.zzhfg).toString());
            }
            DataReadResult dataReadResult2 = this.zzhfh;
            if (dataReadResult2 == null) {
                this.zzhfh = dataReadResult;
            } else {
                dataReadResult2.zzb(dataReadResult);
            }
            int i = this.zzhfg + 1;
            this.zzhfg = i;
            if (i == this.zzhfh.zzaqx()) {
                this.zzgbw.setResult(this.zzhfh);
            }
        }
    }
}
