package com.google.android.gms.internal;

import com.google.android.gms.internal.zzfek;
import com.google.android.gms.internal.zzfel;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

/* loaded from: classes.dex */
public abstract class zzfel<MessageType extends zzfek<MessageType, BuilderType>, BuilderType extends zzfel<MessageType, BuilderType>> implements zzfhf {
    /* access modifiers changed from: protected */
    public static <T> void zza(Iterable<T> iterable, List<? super T> list) {
        zzffz.checkNotNull(iterable);
        if (iterable instanceof zzfgl) {
            List<?> zzcyl = ((zzfgl) iterable).zzcyl();
            zzfgl zzfgl = (zzfgl) list;
            int size = list.size();
            for (Object obj : zzcyl) {
                if (obj == null) {
                    String sb = new StringBuilder(37).append("Element at index ").append(zzfgl.size() - size).append(" is null.").toString();
                    for (int size2 = zzfgl.size() - 1; size2 >= size; size2--) {
                        zzfgl.remove(size2);
                    }
                    throw new NullPointerException(sb);
                } else if (!(obj instanceof zzfes)) {
                    zzfgl.add((String) obj);
                }
            }
        } else if (iterable instanceof zzfhl) {
            list.addAll((Collection) iterable);
        } else {
            zzb(iterable, list);
        }
    }

    private static <T> void zzb(Iterable<T> iterable, List<? super T> list) {
        if ((list instanceof ArrayList) && (iterable instanceof Collection)) {
            ((ArrayList) list).ensureCapacity(list.size() + ((Collection) iterable).size());
        }
        int size = list.size();
        for (T t : iterable) {
            if (t == null) {
                String sb = new StringBuilder(37).append("Element at index ").append(list.size() - size).append(" is null.").toString();
                for (int size2 = list.size() - 1; size2 >= size; size2--) {
                    list.remove(size2);
                }
                throw new NullPointerException(sb);
            }
            list.add(t);
        }
    }

    protected abstract BuilderType zza(MessageType messagetype);

    /* renamed from: zza */
    public abstract BuilderType zzb(zzffb zzffb, zzffm zzffm) throws IOException;

    /* renamed from: zzcvh */
    public abstract BuilderType clone();

    /* JADX DEBUG: Multi-variable search result rejected for r1v0, resolved type: com.google.android.gms.internal.zzfel<MessageType extends com.google.android.gms.internal.zzfek<MessageType, BuilderType>, BuilderType extends com.google.android.gms.internal.zzfel<MessageType, BuilderType>> */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.zzfhf
    public final /* synthetic */ zzfhf zzd(zzfhe zzfhe) {
        if (zzcxq().getClass().isInstance(zzfhe)) {
            return zza((zzfek) zzfhe);
        }
        throw new IllegalArgumentException("mergeFrom(MessageLite) can only merge messages of the same type.");
    }
}
