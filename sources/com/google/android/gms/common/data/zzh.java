package com.google.android.gms.common.data;

import java.util.NoSuchElementException;

/* loaded from: classes.dex */
public final class zzh<T> extends zzb<T> {
    private T zzfwq;

    public zzh(DataBuffer<T> dataBuffer) {
        super(dataBuffer);
    }

    @Override // com.google.android.gms.common.data.zzb, java.util.Iterator
    public final T next() {
        if (hasNext()) {
            this.zzfvv++;
            if (this.zzfvv == 0) {
                T t = (T) this.zzfvu.get(0);
                this.zzfwq = t;
                if (!(t instanceof zzc)) {
                    String valueOf = String.valueOf(this.zzfwq.getClass());
                    throw new IllegalStateException(new StringBuilder(String.valueOf(valueOf).length() + 44).append("DataBuffer reference of type ").append(valueOf).append(" is not movable").toString());
                }
            } else {
                ((zzc) this.zzfwq).zzbx(this.zzfvv);
            }
            return this.zzfwq;
        }
        throw new NoSuchElementException(new StringBuilder(46).append("Cannot advance the iterator beyond ").append(this.zzfvv).toString());
    }
}
