package com.google.android.gms.common.api.internal;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbk extends Handler {
    private /* synthetic */ zzbi zzfsw;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbk(zzbi zzbi, Looper looper) {
        super(looper);
        this.zzfsw = zzbi;
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        int i = message.what;
        if (i == 1) {
            ((zzbj) message.obj).zzc(this.zzfsw);
        } else if (i != 2) {
            Log.w("GACStateManager", new StringBuilder(31).append("Unknown message id: ").append(message.what).toString());
        } else {
            throw ((RuntimeException) message.obj);
        }
    }
}
