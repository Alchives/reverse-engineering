package com.google.android.gms.internal;

import com.chipsea.btlib.model.DataType;
import java.io.IOException;
import java.io.InputStream;
import java.util.Objects;

/* loaded from: classes.dex */
final class zzfhu extends InputStream {
    private int mark;
    private zzfht zzpjp;
    private zzfey zzpjq;
    private int zzpjr;
    private int zzpjs;
    private int zzpjt;
    private /* synthetic */ zzfhq zzpju;

    public zzfhu(zzfhq zzfhq) {
        this.zzpju = zzfhq;
        initialize();
    }

    private final void initialize() {
        zzfht zzfht = new zzfht(this.zzpju);
        this.zzpjp = zzfht;
        zzfey zzfey = (zzfey) zzfht.next();
        this.zzpjq = zzfey;
        this.zzpjr = zzfey.size();
        this.zzpjs = 0;
        this.zzpjt = 0;
    }

    private final void zzczd() {
        int i;
        if (this.zzpjq != null && this.zzpjs == (i = this.zzpjr)) {
            this.zzpjt += i;
            this.zzpjs = 0;
            if (this.zzpjp.hasNext()) {
                zzfey zzfey = (zzfey) this.zzpjp.next();
                this.zzpjq = zzfey;
                this.zzpjr = zzfey.size();
                return;
            }
            this.zzpjq = null;
            this.zzpjr = 0;
        }
    }

    private final int zzj(byte[] bArr, int i, int i2) {
        int i3 = i2;
        while (true) {
            if (i3 <= 0) {
                break;
            }
            zzczd();
            if (this.zzpjq != null) {
                int min = Math.min(this.zzpjr - this.zzpjs, i3);
                if (bArr != null) {
                    this.zzpjq.zza(bArr, this.zzpjs, i, min);
                    i += min;
                }
                this.zzpjs += min;
                i3 -= min;
            } else if (i3 == i2) {
                return -1;
            }
        }
        return i2 - i3;
    }

    @Override // java.io.InputStream
    public final int available() throws IOException {
        return this.zzpju.size() - (this.zzpjt + this.zzpjs);
    }

    @Override // java.io.InputStream
    public final void mark(int i) {
        this.mark = this.zzpjt + this.zzpjs;
    }

    @Override // java.io.InputStream
    public final boolean markSupported() {
        return true;
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        zzczd();
        zzfey zzfey = this.zzpjq;
        if (zzfey == null) {
            return -1;
        }
        int i = this.zzpjs;
        this.zzpjs = i + 1;
        return zzfey.zzkn(i) & DataType.EXTEND;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i, int i2) {
        Objects.requireNonNull(bArr);
        if (i >= 0 && i2 >= 0 && i2 <= bArr.length - i) {
            return zzj(bArr, i, i2);
        }
        throw new IndexOutOfBoundsException();
    }

    @Override // java.io.InputStream
    public final synchronized void reset() {
        initialize();
        zzj(null, 0, this.mark);
    }

    @Override // java.io.InputStream
    public final long skip(long j) {
        if (j >= 0) {
            if (j > 2147483647L) {
                j = 2147483647L;
            }
            return (long) zzj(null, 0, (int) j);
        }
        throw new IndexOutOfBoundsException();
    }
}
