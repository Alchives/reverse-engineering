package com.google.android.gms.common.api.internal;

import androidx.collection.ArrayMap;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.AvailabilityException;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public final class zzj {
    private int zzfoe;
    private final ArrayMap<zzh<?>, String> zzfoc = new ArrayMap<>();
    private final TaskCompletionSource<Map<zzh<?>, String>> zzfod = new TaskCompletionSource<>();
    private boolean zzfof = false;
    private final ArrayMap<zzh<?>, ConnectionResult> zzflw = new ArrayMap<>();

    public zzj(Iterable<? extends GoogleApi<?>> iterable) {
        Iterator<? extends GoogleApi<?>> it = iterable.iterator();
        while (it.hasNext()) {
            this.zzflw.put(((GoogleApi) it.next()).zzagn(), null);
        }
        this.zzfoe = this.zzflw.keySet().size();
    }

    public final Task<Map<zzh<?>, String>> getTask() {
        return this.zzfod.getTask();
    }

    public final void zza(zzh<?> zzh, ConnectionResult connectionResult, String str) {
        this.zzflw.put(zzh, connectionResult);
        this.zzfoc.put(zzh, str);
        this.zzfoe--;
        if (!connectionResult.isSuccess()) {
            this.zzfof = true;
        }
        if (this.zzfoe != 0) {
            return;
        }
        if (this.zzfof) {
            this.zzfod.setException(new AvailabilityException(this.zzflw));
            return;
        }
        this.zzfod.setResult(this.zzfoc);
    }

    public final Set<zzh<?>> zzaha() {
        return this.zzflw.keySet();
    }
}
