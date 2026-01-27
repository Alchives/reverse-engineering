package com.google.android.gms.internal;

import java.util.Map;

/* JADX WARN: Incorrect field signature: TK; */
/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzfid implements Comparable<zzfid>, Map.Entry<K, V> {
    private V value;
    private final Comparable zzpkg;
    private /* synthetic */ zzfhy zzpkh;

    /* JADX DEBUG: Multi-variable search result rejected for r2v0, resolved type: K */
    /* JADX WARN: Multi-variable type inference failed */
    /* access modifiers changed from: package-private */
    public zzfid(zzfhy zzfhy, K k, V v) {
        this.zzpkh = zzfhy;
        this.zzpkg = k;
        this.value = v;
    }

    /* access modifiers changed from: package-private */
    public zzfid(zzfhy zzfhy, Map.Entry<K, V> entry) {
        this(zzfhy, (Comparable) entry.getKey(), entry.getValue());
    }

    private static boolean equals(Object obj, Object obj2) {
        return obj == null ? obj2 == null : obj.equals(obj2);
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // java.lang.Comparable
    public final /* synthetic */ int compareTo(zzfid zzfid) {
        return ((Comparable) getKey()).compareTo((Comparable) zzfid.getKey());
    }

    @Override // java.lang.Object, java.util.Map.Entry
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        return equals(this.zzpkg, entry.getKey()) && equals(this.value, entry.getValue());
    }

    @Override // java.util.Map.Entry
    public final /* synthetic */ Object getKey() {
        return this.zzpkg;
    }

    @Override // java.util.Map.Entry
    public final V getValue() {
        return this.value;
    }

    @Override // java.lang.Object, java.util.Map.Entry
    public final int hashCode() {
        Comparable comparable = this.zzpkg;
        int i = 0;
        int hashCode = comparable == null ? 0 : comparable.hashCode();
        V v = this.value;
        if (v != 0) {
            i = v.hashCode();
        }
        return hashCode ^ i;
    }

    @Override // java.util.Map.Entry
    public final V setValue(V v) {
        this.zzpkh.zzczl();
        V v2 = this.value;
        this.value = v;
        return v2;
    }

    @Override // java.lang.Object
    public final String toString() {
        String valueOf = String.valueOf(this.zzpkg);
        String valueOf2 = String.valueOf(this.value);
        return new StringBuilder(String.valueOf(valueOf).length() + 1 + String.valueOf(valueOf2).length()).append(valueOf).append("=").append(valueOf2).toString();
    }
}
