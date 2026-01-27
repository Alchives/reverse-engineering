package com.google.android.gms.auth.api.signin;

import com.google.android.gms.common.api.Scope;
import java.util.Comparator;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final /* synthetic */ class zza implements Comparator {
    static final Comparator zzegz = new zza();

    private zza() {
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        return ((Scope) obj).zzagw().compareTo(((Scope) obj2).zzagw());
    }
}
