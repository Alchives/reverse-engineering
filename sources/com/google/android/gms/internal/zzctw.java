package com.google.android.gms.internal;

import android.database.ContentObserver;
import android.os.Handler;

/* loaded from: classes.dex */
final class zzctw extends ContentObserver {
    private /* synthetic */ zzctv zzjwj;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzctw(zzctv zzctv, Handler handler) {
        super(null);
        this.zzjwj = zzctv;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z) {
        this.zzjwj.zzbcn();
    }
}
