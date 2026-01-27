package com.google.android.gms.internal;

import androidx.appcompat.widget.ActivityChooserView;
import java.io.IOException;
import java.util.ArrayList;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzfhq extends zzfes {
    private static final int[] zzpjg;
    private final int zzpjh;
    private final zzfes zzpji;
    private final zzfes zzpjj;
    private final int zzpjk;
    private final int zzpjl;

    static {
        ArrayList arrayList = new ArrayList();
        int i = 1;
        int i2 = 1;
        while (i > 0) {
            arrayList.add(Integer.valueOf(i));
            i = i2 + i;
            i2 = i;
        }
        arrayList.add(Integer.valueOf((int) ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED));
        zzpjg = new int[arrayList.size()];
        int i3 = 0;
        while (true) {
            int[] iArr = zzpjg;
            if (i3 < iArr.length) {
                iArr[i3] = ((Integer) arrayList.get(i3)).intValue();
                i3++;
            } else {
                return;
            }
        }
    }

    private zzfhq(zzfes zzfes, zzfes zzfes2) {
        this.zzpji = zzfes;
        this.zzpjj = zzfes2;
        int size = zzfes.size();
        this.zzpjk = size;
        this.zzpjh = size + zzfes2.size();
        this.zzpjl = Math.max(zzfes.zzcvn(), zzfes2.zzcvn()) + 1;
    }

    /* access modifiers changed from: package-private */
    public static zzfes zza(zzfes zzfes, zzfes zzfes2) {
        if (zzfes2.size() == 0) {
            return zzfes;
        }
        if (zzfes.size() == 0) {
            return zzfes2;
        }
        int size = zzfes.size() + zzfes2.size();
        if (size < 128) {
            return zzb(zzfes, zzfes2);
        }
        if (zzfes instanceof zzfhq) {
            zzfhq zzfhq = (zzfhq) zzfes;
            if (zzfhq.zzpjj.size() + zzfes2.size() < 128) {
                return new zzfhq(zzfhq.zzpji, zzb(zzfhq.zzpjj, zzfes2));
            } else if (zzfhq.zzpji.zzcvn() > zzfhq.zzpjj.zzcvn() && zzfhq.zzcvn() > zzfes2.zzcvn()) {
                return new zzfhq(zzfhq.zzpji, new zzfhq(zzfhq.zzpjj, zzfes2));
            }
        }
        return size >= zzpjg[Math.max(zzfes.zzcvn(), zzfes2.zzcvn()) + 1] ? new zzfhq(zzfes, zzfes2) : zzfhs.zza(new zzfhs(), zzfes, zzfes2);
    }

    private static zzfes zzb(zzfes zzfes, zzfes zzfes2) {
        int size = zzfes.size();
        int size2 = zzfes2.size();
        byte[] bArr = new byte[size + size2];
        zzfes.zza(bArr, 0, 0, size);
        zzfes2.zza(bArr, 0, size, size2);
        return zzfes.zzba(bArr);
    }

    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:42:0x0043 */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:43:0x0043 */
    @Override // com.google.android.gms.internal.zzfes, java.lang.Object
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzfes)) {
            return false;
        }
        zzfes zzfes = (zzfes) obj;
        if (this.zzpjh != zzfes.size()) {
            return false;
        }
        if (this.zzpjh == 0) {
            return true;
        }
        int zzcvp = zzcvp();
        int zzcvp2 = zzfes.zzcvp();
        if (zzcvp != 0 && zzcvp2 != 0 && zzcvp != zzcvp2) {
            return false;
        }
        zzfht zzfht = new zzfht(this);
        zzfey next = zzfht.next();
        zzfht zzfht2 = new zzfht(zzfes);
        zzfey next2 = zzfht2.next();
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        while (true) {
            int size = next.size() - i;
            int size2 = next2.size() - i2;
            int min = Math.min(size, size2);
            if (!(i == 0 ? next.zza(next2, i2, min) : next2.zza(next, i, min))) {
                return false;
            }
            i3 += min;
            int i4 = this.zzpjh;
            if (i3 < i4) {
                if (min == size) {
                    i = 0;
                    next = zzfht.next();
                } else {
                    i += min;
                    next = next;
                }
                if (min == size2) {
                    next2 = zzfht2.next();
                    i2 = 0;
                } else {
                    i2 += min;
                }
            } else if (i3 == i4) {
                return true;
            } else {
                throw new IllegalStateException();
            }
        }
    }

    @Override // com.google.android.gms.internal.zzfes
    public final int size() {
        return this.zzpjh;
    }

    /* access modifiers changed from: package-private */
    @Override // com.google.android.gms.internal.zzfes
    public final void zza(zzfer zzfer) throws IOException {
        this.zzpji.zza(zzfer);
        this.zzpjj.zza(zzfer);
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzfes
    public final void zzb(byte[] bArr, int i, int i2, int i3) {
        int i4 = i + i3;
        int i5 = this.zzpjk;
        if (i4 <= i5) {
            this.zzpji.zzb(bArr, i, i2, i3);
        } else if (i >= i5) {
            this.zzpjj.zzb(bArr, i - i5, i2, i3);
        } else {
            int i6 = i5 - i;
            this.zzpji.zzb(bArr, i, i2, i6);
            this.zzpjj.zzb(bArr, 0, i2 + i6, i3 - i6);
        }
    }

    @Override // com.google.android.gms.internal.zzfes
    public final zzffb zzcvm() {
        return zzffb.zzi(new zzfhu(this));
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzfes
    public final int zzcvn() {
        return this.zzpjl;
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzfes
    public final boolean zzcvo() {
        return this.zzpjh >= zzpjg[this.zzpjl];
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.internal.zzfes
    public final int zzg(int i, int i2, int i3) {
        int i4 = i2 + i3;
        int i5 = this.zzpjk;
        if (i4 <= i5) {
            return this.zzpji.zzg(i, i2, i3);
        }
        if (i2 >= i5) {
            return this.zzpjj.zzg(i, i2 - i5, i3);
        }
        int i6 = i5 - i2;
        return this.zzpjj.zzg(this.zzpji.zzg(i, i2, i6), 0, i3 - i6);
    }

    @Override // com.google.android.gms.internal.zzfes
    public final byte zzkn(int i) {
        zzy(i, this.zzpjh);
        int i2 = this.zzpjk;
        return i < i2 ? this.zzpji.zzkn(i) : this.zzpjj.zzkn(i - i2);
    }

    @Override // com.google.android.gms.internal.zzfes
    public final zzfes zzx(int i, int i2) {
        int zzh = zzh(i, i2, this.zzpjh);
        if (zzh == 0) {
            return zzfes.zzpfg;
        }
        if (zzh == this.zzpjh) {
            return this;
        }
        int i3 = this.zzpjk;
        if (i2 <= i3) {
            return this.zzpji.zzx(i, i2);
        }
        if (i >= i3) {
            return this.zzpjj.zzx(i - i3, i2 - i3);
        }
        zzfes zzfes = this.zzpji;
        return new zzfhq(zzfes.zzx(i, zzfes.size()), this.zzpjj.zzx(0, i2 - this.zzpjk));
    }
}
