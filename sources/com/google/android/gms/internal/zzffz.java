package com.google.android.gms.internal;

import com.bumptech.glide.load.Key;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.Objects;

/* loaded from: classes.dex */
public final class zzffz {
    public static final byte[] EMPTY_BYTE_ARRAY;
    private static ByteBuffer zzphu;
    private static zzffb zzphv;
    static final Charset UTF_8 = Charset.forName(Key.STRING_CHARSET_NAME);
    private static Charset ISO_8859_1 = Charset.forName("ISO-8859-1");

    static {
        byte[] bArr = new byte[0];
        EMPTY_BYTE_ARRAY = bArr;
        zzphu = ByteBuffer.wrap(bArr);
        zzphv = zzffb.zzbb(bArr);
    }

    /* access modifiers changed from: package-private */
    public static <T> T checkNotNull(T t) {
        Objects.requireNonNull(t);
        return t;
    }

    public static int hashCode(byte[] bArr) {
        int length = bArr.length;
        int zza = zza(length, bArr, 0, length);
        if (zza == 0) {
            return 1;
        }
        return zza;
    }

    /* access modifiers changed from: package-private */
    public static int zza(int i, byte[] bArr, int i2, int i3) {
        for (int i4 = i2; i4 < i2 + i3; i4++) {
            i = (i * 31) + bArr[i4];
        }
        return i;
    }

    /* access modifiers changed from: package-private */
    public static <T> T zzc(T t, String str) {
        Objects.requireNonNull(t, str);
        return t;
    }

    public static int zzde(long j) {
        return (int) (j ^ (j >>> 32));
    }

    public static int zzdg(boolean z) {
        return z ? 1231 : 1237;
    }

    /* access modifiers changed from: package-private */
    public static boolean zzh(zzfhe zzfhe) {
        return false;
    }
}
