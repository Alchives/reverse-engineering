package com.google.android.gms.internal;

import android.os.RemoteException;

/* loaded from: classes.dex */
public final class zzcau extends zzcaq<Long> {
    public zzcau(int i, String str, Long l) {
        super(0, str, l);
    }

    /* access modifiers changed from: private */
    /* renamed from: zzd */
    public final Long zza(zzcay zzcay) {
        try {
            return Long.valueOf(zzcay.getLongFlagValue(getKey(), zziv().longValue(), getSource()));
        } catch (RemoteException unused) {
            return zziv();
        }
    }
}
