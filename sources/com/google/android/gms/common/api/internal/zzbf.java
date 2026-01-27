package com.google.android.gms.common.api.internal;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbf extends Handler {
    private /* synthetic */ zzba zzfsj;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbf(zzba zzba, Looper looper) {
        super(looper);
        this.zzfsj = zzba;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        int i = message.what;
        if (i == 1) {
            this.zzfsj.zzaij();
        } else if (i != 2) {
            Log.w("GoogleApiClientImpl", new StringBuilder(31).append("Unknown message id: ").append(message.what).toString());
        } else {
            this.zzfsj.resume();
        }
    }
}
