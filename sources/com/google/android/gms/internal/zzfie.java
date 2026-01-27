package com.google.android.gms.internal;

import java.util.Iterator;
import java.util.Map;

/* loaded from: classes.dex */
final class zzfie implements Iterator<Map.Entry<K, V>> {
    private int pos;
    private /* synthetic */ zzfhy zzpkh;
    private boolean zzpki;
    private Iterator<Map.Entry<K, V>> zzpkj;

    private zzfie(zzfhy zzfhy) {
        this.zzpkh = zzfhy;
        this.pos = -1;
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzfie(zzfhy zzfhy, zzfhz zzfhz) {
        this(zzfhy);
    }

    private final Iterator<Map.Entry<K, V>> zzczp() {
        if (this.zzpkj == null) {
            this.zzpkj = this.zzpkh.zzpkb.entrySet().iterator();
        }
        return this.zzpkj;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.pos + 1 < this.zzpkh.zzpka.size() || (!this.zzpkh.zzpkb.isEmpty() && zzczp().hasNext());
    }

    @Override // java.util.Iterator
    public final /* synthetic */ Object next() {
        this.zzpki = true;
        int i = this.pos + 1;
        this.pos = i;
        return (Map.Entry) (i < this.zzpkh.zzpka.size() ? this.zzpkh.zzpka.get(this.pos) : zzczp().next());
    }

    @Override // java.util.Iterator
    public final void remove() {
        if (this.zzpki) {
            this.zzpki = false;
            this.zzpkh.zzczl();
            if (this.pos < this.zzpkh.zzpka.size()) {
                zzfhy zzfhy = this.zzpkh;
                int i = this.pos;
                this.pos = i - 1;
                Object unused = zzfhy.zzmc(i);
                return;
            }
            zzczp().remove();
            return;
        }
        throw new IllegalStateException("remove() was called before next()");
    }
}
