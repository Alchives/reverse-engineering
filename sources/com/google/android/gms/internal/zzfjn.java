package com.google.android.gms.internal;

import com.google.android.gms.internal.zzfjm;
import java.io.IOException;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public final class zzfjn<M extends zzfjm<M>, T> {
    public final int tag;
    private int type;
    protected final Class<T> zznfk;
    private zzffu<?, ?> zzpgu;
    protected final boolean zzpnd;

    private zzfjn(int i, Class<T> cls, int i2, boolean z) {
        this(11, cls, null, i2, false);
    }

    private zzfjn(int i, Class<T> cls, zzffu<?, ?> zzffu, int i2, boolean z) {
        this.type = i;
        this.zznfk = cls;
        this.tag = i2;
        this.zzpnd = false;
        this.zzpgu = null;
    }

    public static <M extends zzfjm<M>, T extends zzfjs> zzfjn<M, T> zza(int i, Class<T> cls, long j) {
        return new zzfjn<>(11, cls, (int) j, false);
    }

    private final Object zzan(zzfjj zzfjj) {
        Class componentType = this.zzpnd ? this.zznfk.getComponentType() : this.zznfk;
        try {
            int i = this.type;
            if (i == 10) {
                zzfjs zzfjs = (zzfjs) componentType.newInstance();
                zzfjj.zza(zzfjs, this.tag >>> 3);
                return zzfjs;
            } else if (i == 11) {
                zzfjs zzfjs2 = (zzfjs) componentType.newInstance();
                zzfjj.zza(zzfjs2);
                return zzfjs2;
            } else {
                throw new IllegalArgumentException(new StringBuilder(24).append("Unknown type ").append(this.type).toString());
            }
        } catch (IOException e) {
            throw new IllegalArgumentException("Error reading extension field", e);
        } catch (IllegalAccessException e2) {
            String valueOf = String.valueOf(componentType);
            throw new IllegalArgumentException(new StringBuilder(String.valueOf(valueOf).length() + 33).append("Error creating instance of class ").append(valueOf).toString(), e2);
        } catch (InstantiationException e3) {
            String valueOf2 = String.valueOf(componentType);
            throw new IllegalArgumentException(new StringBuilder(String.valueOf(valueOf2).length() + 33).append("Error creating instance of class ").append(valueOf2).toString(), e3);
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zzfjn)) {
            return false;
        }
        zzfjn zzfjn = (zzfjn) obj;
        return this.type == zzfjn.type && this.zznfk == zzfjn.zznfk && this.tag == zzfjn.tag && this.zzpnd == zzfjn.zzpnd;
    }

    public final int hashCode() {
        return ((((((this.type + 1147) * 31) + this.zznfk.hashCode()) * 31) + this.tag) * 31) + (this.zzpnd ? 1 : 0);
    }

    /* access modifiers changed from: protected */
    public final void zza(Object obj, zzfjk zzfjk) {
        try {
            zzfjk.zzmi(this.tag);
            int i = this.type;
            if (i == 10) {
                ((zzfjs) obj).zza(zzfjk);
                zzfjk.zzz(this.tag >>> 3, 4);
            } else if (i == 11) {
                zzfjk.zzb((zzfjs) obj);
            } else {
                throw new IllegalArgumentException(new StringBuilder(24).append("Unknown type ").append(this.type).toString());
            }
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    /* access modifiers changed from: package-private */
    public final T zzbq(List<zzfju> list) {
        if (list == null) {
            return null;
        }
        if (this.zzpnd) {
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < list.size(); i++) {
                zzfju zzfju = list.get(i);
                if (zzfju.zzjng.length != 0) {
                    arrayList.add(zzan(zzfjj.zzbe(zzfju.zzjng)));
                }
            }
            int size = arrayList.size();
            if (size == 0) {
                return null;
            }
            Class<T> cls = this.zznfk;
            T cast = cls.cast(Array.newInstance(cls.getComponentType(), size));
            for (int i2 = 0; i2 < size; i2++) {
                Array.set(cast, i2, arrayList.get(i2));
            }
            return cast;
        } else if (list.isEmpty()) {
            return null;
        } else {
            return this.zznfk.cast(zzan(zzfjj.zzbe(list.get(list.size() - 1).zzjng)));
        }
    }

    /* access modifiers changed from: protected */
    public final int zzcs(Object obj) {
        int i = this.tag >>> 3;
        int i2 = this.type;
        if (i2 == 10) {
            return (zzfjk.zzlg(i) << 1) + ((zzfjs) obj).zzho();
        }
        if (i2 == 11) {
            return zzfjk.zzb(i, (zzfjs) obj);
        }
        throw new IllegalArgumentException(new StringBuilder(24).append("Unknown type ").append(this.type).toString());
    }
}
