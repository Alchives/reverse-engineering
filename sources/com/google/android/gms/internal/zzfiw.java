package com.google.android.gms.internal;

/* loaded from: classes.dex */
final class zzfiw extends zzfit {
    private static int zza(byte[] bArr, int i, long j, int i2) {
        if (i2 == 0) {
            return zzfis.zzme(i);
        }
        if (i2 == 1) {
            return zzfis.zzaj(i, zzfiq.zzb(bArr, j));
        }
        if (i2 == 2) {
            return zzfis.zzi(i, zzfiq.zzb(bArr, j), zzfiq.zzb(bArr, j + 1));
        }
        throw new AssertionError();
    }

    /* JADX WARNING: Code restructure failed: missing block: B:29:0x0052, code lost:
        return -1;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:59:0x00a9, code lost:
        return -1;
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private static int zzb(byte[] r11, long r12, int r14) {
        /*
            r0 = 0
            r1 = 1
            r3 = 16
            if (r14 >= r3) goto L_0x0009
            r3 = 0
            goto L_0x001b
        L_0x0009:
            r4 = r12
            r3 = 0
        L_0x000b:
            if (r3 >= r14) goto L_0x001a
            long r6 = r4 + r1
            byte r4 = com.google.android.gms.internal.zzfiq.zzb(r11, r4)
            if (r4 >= 0) goto L_0x0016
            goto L_0x001b
        L_0x0016:
            int r3 = r3 + 1
            r4 = r6
            goto L_0x000b
        L_0x001a:
            r3 = r14
        L_0x001b:
            int r14 = r14 - r3
            long r3 = (long) r3
            long r12 = r12 + r3
        L_0x001e:
            r3 = 0
        L_0x001f:
            if (r14 <= 0) goto L_0x0032
            long r3 = r12 + r1
            byte r12 = com.google.android.gms.internal.zzfiq.zzb(r11, r12)
            if (r12 < 0) goto L_0x002f
            int r14 = r14 + -1
            r9 = r3
            r3 = r12
            r12 = r9
            goto L_0x001f
        L_0x002f:
            r9 = r3
            r3 = r12
            r12 = r9
        L_0x0032:
            if (r14 != 0) goto L_0x0035
            return r0
        L_0x0035:
            int r14 = r14 + -1
            r4 = -32
            r5 = -65
            r6 = -1
            if (r3 >= r4) goto L_0x0053
            if (r14 != 0) goto L_0x0041
            return r3
        L_0x0041:
            int r14 = r14 + -1
            r4 = -62
            if (r3 < r4) goto L_0x0052
            long r3 = r12 + r1
            byte r12 = com.google.android.gms.internal.zzfiq.zzb(r11, r12)
            if (r12 <= r5) goto L_0x0050
            goto L_0x0052
        L_0x0050:
            r12 = r3
            goto L_0x001e
        L_0x0052:
            return r6
        L_0x0053:
            r7 = -16
            if (r3 >= r7) goto L_0x007e
            r7 = 2
            if (r14 >= r7) goto L_0x005f
            int r11 = zza(r11, r3, r12, r14)
            return r11
        L_0x005f:
            int r14 = r14 + -2
            long r7 = r12 + r1
            byte r12 = com.google.android.gms.internal.zzfiq.zzb(r11, r12)
            if (r12 > r5) goto L_0x007d
            r13 = -96
            if (r3 != r4) goto L_0x006f
            if (r12 < r13) goto L_0x007d
        L_0x006f:
            r4 = -19
            if (r3 != r4) goto L_0x0075
            if (r12 >= r13) goto L_0x007d
        L_0x0075:
            long r12 = r7 + r1
            byte r3 = com.google.android.gms.internal.zzfiq.zzb(r11, r7)
            if (r3 <= r5) goto L_0x001e
        L_0x007d:
            return r6
        L_0x007e:
            r4 = 3
            if (r14 >= r4) goto L_0x0086
            int r11 = zza(r11, r3, r12, r14)
            return r11
        L_0x0086:
            int r14 = r14 + -3
            long r7 = r12 + r1
            byte r12 = com.google.android.gms.internal.zzfiq.zzb(r11, r12)
            if (r12 > r5) goto L_0x00a9
            int r13 = r3 << 28
            int r12 = r12 + 112
            int r13 = r13 + r12
            int r12 = r13 >> 30
            if (r12 != 0) goto L_0x00a9
            long r12 = r7 + r1
            byte r3 = com.google.android.gms.internal.zzfiq.zzb(r11, r7)
            if (r3 > r5) goto L_0x00a9
            long r3 = r12 + r1
            byte r12 = com.google.android.gms.internal.zzfiq.zzb(r11, r12)
            if (r12 <= r5) goto L_0x0050
        L_0x00a9:
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.zzfiw.zzb(byte[], long, int):int");
    }

    /* access modifiers changed from: package-private */
    @Override // com.google.android.gms.internal.zzfit
    public final int zzb(int i, byte[] bArr, int i2, int i3) {
        if ((i2 | i3 | (bArr.length - i3)) >= 0) {
            long j = (long) i2;
            return zzb(bArr, j, (int) (((long) i3) - j));
        }
        throw new ArrayIndexOutOfBoundsException(String.format("Array length=%d, index=%d, limit=%d", Integer.valueOf(bArr.length), Integer.valueOf(i2), Integer.valueOf(i3)));
    }

    /* access modifiers changed from: package-private */
    @Override // com.google.android.gms.internal.zzfit
    public final int zzb(CharSequence charSequence, byte[] bArr, int i, int i2) {
        char c;
        long j;
        int i3;
        char charAt;
        long j2 = (long) i;
        long j3 = ((long) i2) + j2;
        int length = charSequence.length();
        if (length > i2 || bArr.length - i2 < i) {
            throw new ArrayIndexOutOfBoundsException(new StringBuilder(37).append("Failed writing ").append(charSequence.charAt(length - 1)).append(" at index ").append(i + i2).toString());
        }
        int i4 = 0;
        while (true) {
            c = 128;
            j = 1;
            if (i4 >= length || (charAt = charSequence.charAt(i4)) >= 128) {
                break;
            }
            j2 = 1 + j2;
            zzfiq.zza(bArr, j2, (byte) charAt);
            i4++;
        }
        if (i4 == length) {
            return (int) j2;
        }
        while (i4 < length) {
            char charAt2 = charSequence.charAt(i4);
            if (charAt2 >= c || j2 >= j3) {
                if (charAt2 < 2048 && j2 <= j3 - 2) {
                    long j4 = j2 + j;
                    zzfiq.zza(bArr, j2, (byte) ((charAt2 >>> 6) | 960));
                    j2 = j4 + j;
                    zzfiq.zza(bArr, j4, (byte) ((charAt2 & '?') | 128));
                    j = j;
                } else if ((charAt2 < 55296 || 57343 < charAt2) && j2 <= j3 - 3) {
                    long j5 = j2 + j;
                    zzfiq.zza(bArr, j2, (byte) ((charAt2 >>> '\f') | 480));
                    long j6 = j5 + j;
                    zzfiq.zza(bArr, j5, (byte) (((charAt2 >>> 6) & 63) | 128));
                    j2 = j6 + 1;
                    zzfiq.zza(bArr, j6, (byte) ((charAt2 & '?') | 128));
                    j = 1;
                } else if (j2 <= j3 - 4) {
                    int i5 = i4 + 1;
                    if (i5 != length) {
                        char charAt3 = charSequence.charAt(i5);
                        if (Character.isSurrogatePair(charAt2, charAt3)) {
                            int codePoint = Character.toCodePoint(charAt2, charAt3);
                            long j7 = j2 + 1;
                            zzfiq.zza(bArr, j2, (byte) ((codePoint >>> 18) | 240));
                            long j8 = j7 + 1;
                            zzfiq.zza(bArr, j7, (byte) (((codePoint >>> 12) & 63) | 128));
                            long j9 = j8 + 1;
                            zzfiq.zza(bArr, j8, (byte) (((codePoint >>> 6) & 63) | 128));
                            j = 1;
                            j2 = j9 + 1;
                            zzfiq.zza(bArr, j9, (byte) ((codePoint & 63) | 128));
                            i4 = i5;
                        } else {
                            i4 = i5;
                        }
                    }
                    throw new zzfiv(i4 - 1, length);
                } else if (55296 > charAt2 || charAt2 > 57343 || ((i3 = i4 + 1) != length && Character.isSurrogatePair(charAt2, charSequence.charAt(i3)))) {
                    throw new ArrayIndexOutOfBoundsException(new StringBuilder(46).append("Failed writing ").append(charAt2).append(" at index ").append(j2).toString());
                } else {
                    throw new zzfiv(i4, length);
                }
                i4++;
                c = 128;
            } else {
                j2 += j;
                zzfiq.zza(bArr, j2, (byte) charAt2);
                j = j;
            }
            i4++;
            c = 128;
        }
        return (int) j2;
    }
}
