package com.google.android.gms.internal;

import androidx.appcompat.widget.ActivityChooserView;
import com.chipsea.btlib.model.DataType;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzffe extends zzffb {
    private final byte[] buffer;
    private int pos;
    private int zzpfr;
    private int zzpft;
    private int zzpfu;
    private final InputStream zzpfv;
    private int zzpfw;
    private int zzpfx;
    private zzfff zzpfy;

    private zzffe(InputStream inputStream, int i) {
        super();
        this.zzpfu = ActivityChooserView.ActivityChooserViewAdapter.MAX_ACTIVITY_COUNT_UNLIMITED;
        this.zzpfy = null;
        zzffz.zzc(inputStream, "input");
        this.zzpfv = inputStream;
        this.buffer = new byte[i];
        this.zzpfw = 0;
        this.pos = 0;
        this.zzpfx = 0;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:37:0x00b0, code lost:
        if (((long) r2[r0]) >= 0) goto L_0x00b4;
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private final long zzcwn() throws java.io.IOException {
        /*
        // Method dump skipped, instructions count: 189
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.zzffe.zzcwn():long");
    }

    private final int zzcwo() throws IOException {
        int i = this.pos;
        if (this.zzpfw - i < 4) {
            zzkw(4);
            i = this.pos;
        }
        byte[] bArr = this.buffer;
        this.pos = i + 4;
        return ((bArr[i + 3] & DataType.EXTEND) << 24) | (bArr[i] & DataType.EXTEND) | ((bArr[i + 1] & DataType.EXTEND) << 8) | ((bArr[i + 2] & DataType.EXTEND) << 16);
    }

    private final long zzcwp() throws IOException {
        int i = this.pos;
        if (this.zzpfw - i < 8) {
            zzkw(8);
            i = this.pos;
        }
        byte[] bArr = this.buffer;
        this.pos = i + 8;
        return ((((long) bArr[i + 7]) & 255) << 56) | (((long) bArr[i]) & 255) | ((((long) bArr[i + 1]) & 255) << 8) | ((((long) bArr[i + 2]) & 255) << 16) | ((((long) bArr[i + 3]) & 255) << 24) | ((((long) bArr[i + 4]) & 255) << 32) | ((((long) bArr[i + 5]) & 255) << 40) | ((((long) bArr[i + 6]) & 255) << 48);
    }

    private final void zzcwq() {
        int i = this.zzpfw + this.zzpfr;
        this.zzpfw = i;
        int i2 = this.zzpfx + i;
        int i3 = this.zzpfu;
        if (i2 > i3) {
            int i4 = i2 - i3;
            this.zzpfr = i4;
            this.zzpfw = i - i4;
            return;
        }
        this.zzpfr = 0;
    }

    private final byte zzcwr() throws IOException {
        if (this.pos == this.zzpfw) {
            zzkw(1);
        }
        byte[] bArr = this.buffer;
        int i = this.pos;
        this.pos = i + 1;
        return bArr[i];
    }

    private final void zzkw(int i) throws IOException {
        if (zzkx(i)) {
            return;
        }
        if (i > (this.zzpfo - this.zzpfx) - this.pos) {
            throw zzfge.zzcyh();
        }
        throw zzfge.zzcya();
    }

    private final boolean zzkx(int i) throws IOException {
        while (this.pos + i > this.zzpfw) {
            int i2 = this.zzpfo;
            int i3 = this.zzpfx;
            int i4 = this.pos;
            if (i > (i2 - i3) - i4 || i3 + i4 + i > this.zzpfu) {
                return false;
            }
            if (i4 > 0) {
                int i5 = this.zzpfw;
                if (i5 > i4) {
                    byte[] bArr = this.buffer;
                    System.arraycopy(bArr, i4, bArr, 0, i5 - i4);
                }
                this.zzpfx += i4;
                this.zzpfw -= i4;
                this.pos = 0;
            }
            InputStream inputStream = this.zzpfv;
            byte[] bArr2 = this.buffer;
            int i6 = this.zzpfw;
            int read = inputStream.read(bArr2, i6, Math.min(bArr2.length - i6, (this.zzpfo - this.zzpfx) - this.zzpfw));
            if (read == 0 || read < -1 || read > this.buffer.length) {
                throw new IllegalStateException(new StringBuilder(102).append("InputStream#read(byte[]) returned invalid result: ").append(read).append("\nThe InputStream implementation is buggy.").toString());
            } else if (read <= 0) {
                return false;
            } else {
                this.zzpfw += read;
                zzcwq();
                if (this.zzpfw >= i) {
                    return true;
                }
            }
        }
        throw new IllegalStateException(new StringBuilder(77).append("refillBuffer() called when ").append(i).append(" bytes were already available in buffer").toString());
    }

    private final byte[] zzky(int i) throws IOException {
        byte[] zzkz = zzkz(i);
        if (zzkz != null) {
            return zzkz;
        }
        int i2 = this.pos;
        int i3 = this.zzpfw;
        int i4 = i3 - i2;
        this.zzpfx += i3;
        this.pos = 0;
        this.zzpfw = 0;
        List<byte[]> zzla = zzla(i - i4);
        byte[] bArr = new byte[i];
        System.arraycopy(this.buffer, i2, bArr, 0, i4);
        for (byte[] bArr2 : zzla) {
            System.arraycopy(bArr2, 0, bArr, i4, bArr2.length);
            i4 += bArr2.length;
        }
        return bArr;
    }

    private final byte[] zzkz(int i) throws IOException {
        if (i == 0) {
            return zzffz.EMPTY_BYTE_ARRAY;
        }
        if (i >= 0) {
            int i2 = this.zzpfx + this.pos + i;
            if (i2 - this.zzpfo <= 0) {
                int i3 = this.zzpfu;
                if (i2 <= i3) {
                    int i4 = this.zzpfw - this.pos;
                    int i5 = i - i4;
                    if (i5 >= 4096 && i5 > this.zzpfv.available()) {
                        return null;
                    }
                    byte[] bArr = new byte[i];
                    System.arraycopy(this.buffer, this.pos, bArr, 0, i4);
                    this.zzpfx += this.zzpfw;
                    this.pos = 0;
                    this.zzpfw = 0;
                    while (i4 < i) {
                        int read = this.zzpfv.read(bArr, i4, i - i4);
                        if (read != -1) {
                            this.zzpfx += read;
                            i4 += read;
                        } else {
                            throw zzfge.zzcya();
                        }
                    }
                    return bArr;
                }
                zzku((i3 - this.zzpfx) - this.pos);
                throw zzfge.zzcya();
            }
            throw zzfge.zzcyh();
        }
        throw zzfge.zzcyb();
    }

    private final List<byte[]> zzla(int i) throws IOException {
        ArrayList arrayList = new ArrayList();
        while (i > 0) {
            int min = Math.min(i, 4096);
            byte[] bArr = new byte[min];
            int i2 = 0;
            while (i2 < min) {
                int read = this.zzpfv.read(bArr, i2, min - i2);
                if (read != -1) {
                    this.zzpfx += read;
                    i2 += read;
                } else {
                    throw zzfge.zzcya();
                }
            }
            i -= min;
            arrayList.add(bArr);
        }
        return arrayList;
    }

    @Override // com.google.android.gms.internal.zzffb
    public final double readDouble() throws IOException {
        return Double.longBitsToDouble(zzcwp());
    }

    @Override // com.google.android.gms.internal.zzffb
    public final float readFloat() throws IOException {
        return Float.intBitsToFloat(zzcwo());
    }

    @Override // com.google.android.gms.internal.zzffb
    public final String readString() throws IOException {
        int zzcwi = zzcwi();
        if (zzcwi > 0 && zzcwi <= this.zzpfw - this.pos) {
            String str = new String(this.buffer, this.pos, zzcwi, zzffz.UTF_8);
            this.pos += zzcwi;
            return str;
        } else if (zzcwi == 0) {
            return "";
        } else {
            if (zzcwi > this.zzpfw) {
                return new String(zzky(zzcwi), zzffz.UTF_8);
            }
            zzkw(zzcwi);
            String str2 = new String(this.buffer, this.pos, zzcwi, zzffz.UTF_8);
            this.pos += zzcwi;
            return str2;
        }
    }

    @Override // com.google.android.gms.internal.zzffb
    public final <T extends zzffu<T, ?>> T zza(T t, zzffm zzffm) throws IOException {
        int zzcwi = zzcwi();
        if (this.zzpfm < this.zzpfn) {
            int zzks = zzks(zzcwi);
            this.zzpfm++;
            T t2 = (T) zzffu.zza(t, this, zzffm);
            zzkp(0);
            this.zzpfm--;
            zzkt(zzks);
            return t2;
        }
        throw zzfge.zzcyg();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final void zza(zzfhf zzfhf, zzffm zzffm) throws IOException {
        int zzcwi = zzcwi();
        if (this.zzpfm < this.zzpfn) {
            int zzks = zzks(zzcwi);
            this.zzpfm++;
            zzfhf.zzb(this, zzffm);
            zzkp(0);
            this.zzpfm--;
            zzkt(zzks);
            return;
        }
        throw zzfge.zzcyg();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcvt() throws IOException {
        if (zzcwl()) {
            this.zzpft = 0;
            return 0;
        }
        int zzcwi = zzcwi();
        this.zzpft = zzcwi;
        if ((zzcwi >>> 3) != 0) {
            return zzcwi;
        }
        throw zzfge.zzcyd();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final long zzcvu() throws IOException {
        return zzcwn();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final long zzcvv() throws IOException {
        return zzcwn();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcvw() throws IOException {
        return zzcwi();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final long zzcvx() throws IOException {
        return zzcwp();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcvy() throws IOException {
        return zzcwo();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final boolean zzcvz() throws IOException {
        return zzcwn() != 0;
    }

    @Override // com.google.android.gms.internal.zzffb
    public final String zzcwa() throws IOException {
        byte[] bArr;
        int zzcwi = zzcwi();
        int i = this.pos;
        int i2 = this.zzpfw;
        if (zzcwi <= i2 - i && zzcwi > 0) {
            bArr = this.buffer;
            this.pos = i + zzcwi;
        } else if (zzcwi == 0) {
            return "";
        } else {
            if (zzcwi <= i2) {
                zzkw(zzcwi);
                bArr = this.buffer;
                this.pos = zzcwi;
            } else {
                bArr = zzky(zzcwi);
            }
            i = 0;
        }
        if (zzfis.zzk(bArr, i, i + zzcwi)) {
            return new String(bArr, i, zzcwi, zzffz.UTF_8);
        }
        throw zzfge.zzcyi();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final zzfes zzcwb() throws IOException {
        int zzcwi = zzcwi();
        int i = this.zzpfw;
        int i2 = this.pos;
        if (zzcwi <= i - i2 && zzcwi > 0) {
            zzfes zze = zzfes.zze(this.buffer, i2, zzcwi);
            this.pos += zzcwi;
            return zze;
        } else if (zzcwi == 0) {
            return zzfes.zzpfg;
        } else {
            byte[] zzkz = zzkz(zzcwi);
            if (zzkz != null) {
                return zzfes.zzba(zzkz);
            }
            int i3 = this.pos;
            int i4 = this.zzpfw;
            int i5 = i4 - i3;
            this.zzpfx += i4;
            this.pos = 0;
            this.zzpfw = 0;
            List<byte[]> zzla = zzla(zzcwi - i5);
            ArrayList arrayList = new ArrayList(zzla.size() + 1);
            arrayList.add(zzfes.zze(this.buffer, i3, i5));
            for (byte[] bArr : zzla) {
                arrayList.add(zzfes.zzba(bArr));
            }
            return zzfes.zzf(arrayList);
        }
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcwc() throws IOException {
        return zzcwi();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcwd() throws IOException {
        return zzcwi();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcwe() throws IOException {
        return zzcwo();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final long zzcwf() throws IOException {
        return zzcwp();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcwg() throws IOException {
        return zzkv(zzcwi());
    }

    @Override // com.google.android.gms.internal.zzffb
    public final long zzcwh() throws IOException {
        return zzcs(zzcwn());
    }

    /* JADX WARNING: Code restructure failed: missing block: B:31:0x0066, code lost:
        if (r2[r3] >= 0) goto L_0x0068;
     */
    @Override // com.google.android.gms.internal.zzffb
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public final int zzcwi() throws java.io.IOException {
        /*
            r5 = this;
            int r0 = r5.pos
            int r1 = r5.zzpfw
            if (r1 == r0) goto L_0x006b
            byte[] r2 = r5.buffer
            int r3 = r0 + 1
            byte r0 = r2[r0]
            if (r0 < 0) goto L_0x0011
            r5.pos = r3
            return r0
        L_0x0011:
            int r1 = r1 - r3
            r4 = 9
            if (r1 < r4) goto L_0x006b
            int r1 = r3 + 1
            byte r3 = r2[r3]
            int r3 = r3 << 7
            r0 = r0 ^ r3
            if (r0 >= 0) goto L_0x0022
            r0 = r0 ^ -128(0xffffffffffffff80, float:NaN)
            goto L_0x0068
        L_0x0022:
            int r3 = r1 + 1
            byte r1 = r2[r1]
            int r1 = r1 << 14
            r0 = r0 ^ r1
            if (r0 < 0) goto L_0x002f
            r0 = r0 ^ 16256(0x3f80, float:2.278E-41)
        L_0x002d:
            r1 = r3
            goto L_0x0068
        L_0x002f:
            int r1 = r3 + 1
            byte r3 = r2[r3]
            int r3 = r3 << 21
            r0 = r0 ^ r3
            if (r0 >= 0) goto L_0x003d
            r2 = -2080896(0xffffffffffe03f80, float:NaN)
            r0 = r0 ^ r2
            goto L_0x0068
        L_0x003d:
            int r3 = r1 + 1
            byte r1 = r2[r1]
            int r4 = r1 << 28
            r0 = r0 ^ r4
            r4 = 266354560(0xfe03f80, float:2.2112565E-29)
            r0 = r0 ^ r4
            if (r1 >= 0) goto L_0x002d
            int r1 = r3 + 1
            byte r3 = r2[r3]
            if (r3 >= 0) goto L_0x0068
            int r3 = r1 + 1
            byte r1 = r2[r1]
            if (r1 >= 0) goto L_0x002d
            int r1 = r3 + 1
            byte r3 = r2[r3]
            if (r3 >= 0) goto L_0x0068
            int r3 = r1 + 1
            byte r1 = r2[r1]
            if (r1 >= 0) goto L_0x002d
            int r1 = r3 + 1
            byte r2 = r2[r3]
            if (r2 < 0) goto L_0x006b
        L_0x0068:
            r5.pos = r1
            return r0
        L_0x006b:
            long r0 = r5.zzcwj()
            int r1 = (int) r0
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.zzffe.zzcwi():int");
    }

    /* access modifiers changed from: package-private */
    @Override // com.google.android.gms.internal.zzffb
    public final long zzcwj() throws IOException {
        long j = 0;
        for (int i = 0; i < 64; i += 7) {
            byte zzcwr = zzcwr();
            j |= ((long) (zzcwr & Byte.MAX_VALUE)) << i;
            if ((zzcwr & 128) == 0) {
                return j;
            }
        }
        throw zzfge.zzcyc();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcwk() {
        int i = this.zzpfu;
        if (i == Integer.MAX_VALUE) {
            return -1;
        }
        return i - (this.zzpfx + this.pos);
    }

    @Override // com.google.android.gms.internal.zzffb
    public final boolean zzcwl() throws IOException {
        return this.pos == this.zzpfw && !zzkx(1);
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzcwm() {
        return this.zzpfx + this.pos;
    }

    @Override // com.google.android.gms.internal.zzffb
    public final void zzkp(int i) throws zzfge {
        if (this.zzpft != i) {
            throw zzfge.zzcye();
        }
    }

    @Override // com.google.android.gms.internal.zzffb
    public final boolean zzkq(int i) throws IOException {
        int zzcvt;
        int i2 = i & 7;
        int i3 = 0;
        if (i2 == 0) {
            if (this.zzpfw - this.pos >= 10) {
                while (i3 < 10) {
                    byte[] bArr = this.buffer;
                    int i4 = this.pos;
                    this.pos = i4 + 1;
                    if (bArr[i4] < 0) {
                        i3++;
                    }
                }
                throw zzfge.zzcyc();
            }
            while (i3 < 10) {
                if (zzcwr() < 0) {
                    i3++;
                }
            }
            throw zzfge.zzcyc();
            return true;
        } else if (i2 == 1) {
            zzku(8);
            return true;
        } else if (i2 == 2) {
            zzku(zzcwi());
            return true;
        } else if (i2 == 3) {
            do {
                zzcvt = zzcvt();
                if (zzcvt == 0) {
                    break;
                }
            } while (zzkq(zzcvt));
            zzkp(((i >>> 3) << 3) | 4);
            return true;
        } else if (i2 == 4) {
            return false;
        } else {
            if (i2 == 5) {
                zzku(4);
                return true;
            }
            throw zzfge.zzcyf();
        }
    }

    @Override // com.google.android.gms.internal.zzffb
    public final int zzks(int i) throws zzfge {
        if (i >= 0) {
            int i2 = i + this.zzpfx + this.pos;
            int i3 = this.zzpfu;
            if (i2 <= i3) {
                this.zzpfu = i2;
                zzcwq();
                return i3;
            }
            throw zzfge.zzcya();
        }
        throw zzfge.zzcyb();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final void zzkt(int i) {
        this.zzpfu = i;
        zzcwq();
    }

    @Override // com.google.android.gms.internal.zzffb
    public final void zzku(int i) throws IOException {
        int i2 = this.zzpfw;
        int i3 = this.pos;
        if (i <= i2 - i3 && i >= 0) {
            this.pos = i3 + i;
        } else if (i >= 0) {
            int i4 = this.zzpfx;
            int i5 = i4 + i3 + i;
            int i6 = this.zzpfu;
            if (i5 <= i6) {
                int i7 = i2 - i3;
                this.pos = i2;
                while (true) {
                    zzkw(1);
                    int i8 = i - i7;
                    int i9 = this.zzpfw;
                    if (i8 > i9) {
                        i7 += i9;
                        this.pos = i9;
                    } else {
                        this.pos = i8;
                        return;
                    }
                }
            } else {
                zzku((i6 - i4) - i3);
                throw zzfge.zzcya();
            }
        } else {
            throw zzfge.zzcyb();
        }
    }
}
