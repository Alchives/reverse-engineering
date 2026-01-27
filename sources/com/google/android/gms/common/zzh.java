package com.google.android.gms.common;

import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.internal.zzat;
import com.google.android.gms.common.internal.zzau;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.common.util.zzl;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.zzn;
import java.io.UnsupportedEncodingException;
import java.util.Arrays;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public abstract class zzh extends zzau {
    private int zzflb;

    /* access modifiers changed from: protected */
    public zzh(byte[] bArr) {
        if (bArr.length != 25) {
            int length = bArr.length;
            boolean z = false;
            String zza = zzl.zza(bArr, 0, bArr.length, false);
            Log.wtf("GoogleCertificates", new StringBuilder(String.valueOf(zza).length() + 51).append("Cert hash data has incorrect length (").append(length).append("):\n").append(zza).toString(), new Exception());
            bArr = Arrays.copyOfRange(bArr, 0, 25);
            zzbq.checkArgument(bArr.length == 25 ? true : z, new StringBuilder(55).append("cert hash data has incorrect length. length=").append(bArr.length).toString());
        }
        this.zzflb = Arrays.hashCode(bArr);
    }

    /* access modifiers changed from: protected */
    public static byte[] zzfx(String str) {
        try {
            return str.getBytes("ISO-8859-1");
        } catch (UnsupportedEncodingException e) {
            throw new AssertionError(e);
        }
    }

    @Override // java.lang.Object
    public boolean equals(Object obj) {
        IObjectWrapper zzaga;
        if (obj != null && (obj instanceof zzat)) {
            try {
                zzat zzat = (zzat) obj;
                if (zzat.zzagb() == hashCode() && (zzaga = zzat.zzaga()) != null) {
                    return Arrays.equals(getBytes(), (byte[]) zzn.zzx(zzaga));
                }
                return false;
            } catch (RemoteException e) {
                Log.e("GoogleCertificates", "Failed to get Google certificates from remote", e);
            }
        }
        return false;
    }

    abstract byte[] getBytes();

    @Override // java.lang.Object
    public int hashCode() {
        return this.zzflb;
    }

    @Override // com.google.android.gms.common.internal.zzat
    public final IObjectWrapper zzaga() {
        return zzn.zzz(getBytes());
    }

    @Override // com.google.android.gms.common.internal.zzat
    public final int zzagb() {
        return hashCode();
    }
}
