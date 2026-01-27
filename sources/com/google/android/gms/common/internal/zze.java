package com.google.android.gms.common.internal;

import android.app.PendingIntent;
import android.os.Bundle;
import com.google.android.gms.common.ConnectionResult;

/* loaded from: classes.dex */
abstract class zze extends zzi<Boolean> {
    private int statusCode;
    private Bundle zzfyz;
    private /* synthetic */ zzd zzfza;

    /* access modifiers changed from: protected */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zze(zzd zzd, int i, Bundle bundle) {
        super(zzd, true);
        this.zzfza = zzd;
        this.statusCode = i;
        this.zzfyz = bundle;
    }

    protected abstract boolean zzakr();

    protected abstract void zzj(ConnectionResult connectionResult);

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.internal.zzi
    protected final /* synthetic */ void zzw(Boolean bool) {
        PendingIntent pendingIntent = null;
        if (bool == null) {
            this.zzfza.zza(1, (int) null);
            return;
        }
        int i = this.statusCode;
        if (i != 0) {
            if (i != 10) {
                this.zzfza.zza(1, (int) null);
                Bundle bundle = this.zzfyz;
                if (bundle != null) {
                    pendingIntent = (PendingIntent) bundle.getParcelable("pendingIntent");
                }
                zzj(new ConnectionResult(this.statusCode, pendingIntent));
                return;
            }
            this.zzfza.zza(1, (int) null);
            throw new IllegalStateException("A fatal developer error has occurred. Check the logs for further information.");
        } else if (!zzakr()) {
            this.zzfza.zza(1, (int) null);
            zzj(new ConnectionResult(8, null));
        }
    }
}
