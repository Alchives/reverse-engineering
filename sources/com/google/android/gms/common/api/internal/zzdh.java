package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;

/* loaded from: classes.dex */
final class zzdh implements Runnable {
    private /* synthetic */ Result zzfve;
    private /* synthetic */ zzdg zzfvf;

    /* access modifiers changed from: package-private */
    public zzdh(zzdg zzdg, Result result) {
        this.zzfvf = zzdg;
        this.zzfve = result;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            try {
                BasePendingResult.zzfot.set(true);
                this.zzfvf.zzfvc.sendMessage(this.zzfvf.zzfvc.obtainMessage(0, this.zzfvf.zzfux.onSuccess(this.zzfve)));
                BasePendingResult.zzfot.set(false);
                zzdg zzdg = this.zzfvf;
                zzdg.zzd(this.zzfve);
                GoogleApiClient googleApiClient = (GoogleApiClient) this.zzfvf.zzfow.get();
                if (googleApiClient != null) {
                    googleApiClient.zzb(this.zzfvf);
                }
            } catch (RuntimeException e) {
                this.zzfvf.zzfvc.sendMessage(this.zzfvf.zzfvc.obtainMessage(1, e));
                BasePendingResult.zzfot.set(false);
                zzdg zzdg2 = this.zzfvf;
                zzdg.zzd(this.zzfve);
                GoogleApiClient googleApiClient2 = (GoogleApiClient) this.zzfvf.zzfow.get();
                if (googleApiClient2 != null) {
                    googleApiClient2.zzb(this.zzfvf);
                }
            }
        } catch (Throwable th) {
            BasePendingResult.zzfot.set(false);
            zzdg zzdg3 = this.zzfvf;
            zzdg.zzd(this.zzfve);
            GoogleApiClient googleApiClient3 = (GoogleApiClient) this.zzfvf.zzfow.get();
            if (googleApiClient3 != null) {
                googleApiClient3.zzb(this.zzfvf);
            }
            throw th;
        }
    }
}
