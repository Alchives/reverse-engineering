package com.google.android.gms.internal;

/* loaded from: classes.dex */
final class zzffp {
    private static final zzffn<?> zzpgi = new zzffo();
    private static final zzffn<?> zzpgj = zzcxc();

    private static zzffn<?> zzcxc() {
        try {
            return (zzffn) Class.forName("com.google.protobuf.ExtensionSchemaFull").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception unused) {
            return null;
        }
    }

    /* access modifiers changed from: package-private */
    public static zzffn<?> zzcxd() {
        return zzpgi;
    }

    /* access modifiers changed from: package-private */
    public static zzffn<?> zzcxe() {
        zzffn<?> zzffn = zzpgj;
        if (zzffn != null) {
            return zzffn;
        }
        throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
    }
}
