package com.google.android.gms.internal;

import java.util.Comparator;

/* loaded from: classes.dex */
final class zzak implements Comparator<byte[]> {
    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, java.lang.Object] */
    @Override // java.util.Comparator
    public final /* synthetic */ int compare(byte[] bArr, byte[] bArr2) {
        return bArr.length - bArr2.length;
    }
}
