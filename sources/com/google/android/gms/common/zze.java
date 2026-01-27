package com.google.android.gms.common;

import com.google.android.gms.common.api.internal.zzh;
import com.google.android.gms.tasks.Continuation;
import com.google.android.gms.tasks.Task;
import java.util.Map;

/* loaded from: classes.dex */
final class zze implements Continuation<Map<zzh<?>, String>, Void> {
    /* access modifiers changed from: package-private */
    public zze(GoogleApiAvailability googleApiAvailability) {
    }

    /* Return type fixed from 'java.lang.Object' to match base method */
    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.tasks.Task] */
    @Override // com.google.android.gms.tasks.Continuation
    public final /* synthetic */ Void then(Task<Map<zzh<?>, String>> task) throws Exception {
        task.getResult();
        return null;
    }
}
