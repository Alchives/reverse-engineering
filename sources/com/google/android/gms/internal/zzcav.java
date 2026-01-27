package com.google.android.gms.internal;

import android.os.RemoteException;

/* loaded from: classes.dex */
public final class zzcav extends zzcaq<String> {
    public zzcav(int i, String str, String str2) {
        super(0, str, str2);
    }

    /* access modifiers changed from: private */
    /* renamed from: zze */
    public final String zza(zzcay zzcay) {
        try {
            return zzcay.getStringFlagValue(getKey(), zziv(), getSource());
        } catch (RemoteException unused) {
            return zziv();
        }
    }
}
