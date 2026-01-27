package com.google.android.gms.internal;

import java.io.IOException;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public class zzfez extends zzfey {
    protected final byte[] zzjng;

    /* access modifiers changed from: package-private */
    public zzfez(byte[] bArr) {
        this.zzjng = bArr;
    }

    @Override // com.google.android.gms.internal.zzfes, java.lang.Object
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzfes) || size() != ((zzfes) obj).size()) {
            return false;
        }
        if (size() == 0) {
            return true;
        }
        if (!(obj instanceof zzfez)) {
            return obj.equals(this);
        }
        zzfez zzfez = (zzfez) obj;
        int zzcvp = zzcvp();
        int zzcvp2 = zzfez.zzcvp();
        if (zzcvp == 0 || zzcvp2 == 0 || zzcvp == zzcvp2) {
            return zza(zzfez, 0, size());
        }
        return false;
    }

    @Override // com.google.android.gms.internal.zzfes
    public int size() {
        return this.zzjng.length;
    }

    /* access modifiers changed from: package-private */
    @Override // com.google.android.gms.internal.zzfes
    public final void zza(zzfer zzfer) throws IOException {
        zzfer.zzd(this.zzjng, zzcvq(), size());
    }

    @Override // com.google.android.gms.internal.zzfey
    final boolean zza(zzfes zzfes, int i, int i2) {
        if (i2 <= zzfes.size()) {
            int i3 = i + i2;
            if (i3 > zzfes.size()) {
                throw new IllegalArgumentException(new StringBuilder(59).append("Ran off end of other: ").append(i).append(", ").append(i2).append(", ").append(zzfes.size()).toString());
            } else if (!(zzfes instanceof zzfez)) {
                return zzfes.zzx(i, i3).equals(zzx(0, i2));
            } else {
                zzfez zzfez = (zzfez) zzfes;
                byte[] bArr = this.zzjng;
                byte[] bArr2 = zzfez.zzjng;
                int zzcvq = zzcvq() + i2;
                int zzcvq2 = zzcvq();
                int zzcvq3 = zzfez.zzcvq() + i;
                while (zzcvq2 < zzcvq) {
                    if (bArr[zzcvq2] != bArr2[zzcvq3]) {
                        return false;
                    }
                    zzcvq2++;
                    zzcvq3++;
                }
                return true;
            }
        } else {
            throw new IllegalArgumentException(new StringBuilder(40).append("Length too large: ").append(i2).append(size()).toString());
        }
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzfes
    public void zzb(byte[] bArr, int i, int i2, int i3) {
        System.arraycopy(this.zzjng, i, bArr, i2, i3);
    }

    @Override // com.google.android.gms.internal.zzfes
    public final zzffb zzcvm() {
        return zzffb.zzb(this.zzjng, zzcvq(), size(), true);
    }

    /* access modifiers changed from: protected */
    public int zzcvq() {
        return 0;
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzfes
    public final int zzg(int i, int i2, int i3) {
        return zzffz.zza(i, this.zzjng, zzcvq() + i2, i3);
    }

    @Override // com.google.android.gms.internal.zzfes
    public byte zzkn(int i) {
        return this.zzjng[i];
    }

    @Override // com.google.android.gms.internal.zzfes
    public final zzfes zzx(int i, int i2) {
        int zzh = zzh(i, i2, size());
        return zzh == 0 ? zzfes.zzpfg : new zzfev(this.zzjng, zzcvq() + i, zzh);
    }
}
