package com.google.android.gms.internal;

import android.os.DeadObjectException;

/* loaded from: classes.dex */
final class zzcdu implements zzcfu<zzcez> {
    private /* synthetic */ zzcdt zziku;

    /* access modifiers changed from: package-private */
    public zzcdu(zzcdt zzcdt) {
        this.zziku = zzcdt;
    }

    @Override // com.google.android.gms.internal.zzcfu
    public final void zzakm() {
        this.zziku.zzakm();
    }

    /* Return type fixed from 'android.os.IInterface' to match base method */
    @Override // com.google.android.gms.internal.zzcfu
    public final /* synthetic */ zzcez zzakn() throws DeadObjectException {
        return (zzcez) this.zziku.zzakn();
    }
}
