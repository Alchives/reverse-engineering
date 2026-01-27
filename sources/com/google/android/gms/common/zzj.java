package com.google.android.gms.common;

import java.lang.ref.WeakReference;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzj extends zzh {
    private static final WeakReference<byte[]> zzfle = new WeakReference<>(null);
    private WeakReference<byte[]> zzfld = zzfle;

    /* access modifiers changed from: package-private */
    public zzj(byte[] bArr) {
        super(bArr);
    }

    @Override // com.google.android.gms.common.zzh
    final byte[] getBytes() {
        byte[] bArr;
        synchronized (this) {
            bArr = this.zzfld.get();
            if (bArr == null) {
                bArr = zzagc();
                this.zzfld = new WeakReference<>(bArr);
            }
        }
        return bArr;
    }

    protected abstract byte[] zzagc();
}
