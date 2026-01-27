package com.google.android.gms.internal;

import android.database.ContentObserver;
import android.os.Handler;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzdmg extends ContentObserver {
    /* access modifiers changed from: package-private */
    public zzdmg(Handler handler) {
        super(null);
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z) {
        zzdmf.zzlne.set(true);
    }
}
