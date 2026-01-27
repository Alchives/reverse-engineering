package com.google.android.gms.common.api.internal;

import android.content.Context;
import android.os.Looper;
import androidx.collection.ArrayMap;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.zzr;
import com.google.android.gms.common.internal.zzt;
import com.google.android.gms.common.zzf;
import com.google.android.gms.internal.zzbha;
import com.google.android.gms.internal.zzcxd;
import com.google.android.gms.internal.zzcxe;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.Lock;

/* loaded from: classes.dex */
public final class zzaa implements zzcc {
    private final Looper zzall;
    private final zzbm zzfmi;
    private final Lock zzfps;
    private final zzr zzfpx;
    private final Map<Api<?>, Boolean> zzfqa;
    private final zzba zzfqb;
    private final zzf zzfqc;
    private final Condition zzfqd;
    private final boolean zzfqe;
    private final boolean zzfqf;
    private boolean zzfqh;
    private Map<zzh<?>, ConnectionResult> zzfqi;
    private Map<zzh<?>, ConnectionResult> zzfqj;
    private zzad zzfqk;
    private ConnectionResult zzfql;
    private final Map<Api.zzc<?>, zzz<?>> zzfpy = new HashMap();
    private final Map<Api.zzc<?>, zzz<?>> zzfpz = new HashMap();
    private final Queue<zzm<?, ?>> zzfqg = new LinkedList();

    public zzaa(Context context, Lock lock, Looper looper, zzf zzf, Map<Api.zzc<?>, Api.zze> map, zzr zzr, Map<Api<?>, Boolean> map2, Api.zza<? extends zzcxd, zzcxe> zza, ArrayList<zzt> arrayList, zzba zzba, boolean z) {
        this.zzfps = lock;
        this.zzall = looper;
        this.zzfqd = lock.newCondition();
        this.zzfqc = zzf;
        this.zzfqb = zzba;
        this.zzfqa = map2;
        this.zzfpx = zzr;
        this.zzfqe = z;
        HashMap hashMap = new HashMap();
        for (Api<?> api : map2.keySet()) {
            hashMap.put(api.zzagf(), api);
        }
        HashMap hashMap2 = new HashMap();
        ArrayList<zzt> arrayList2 = arrayList;
        int size = arrayList2.size();
        int i = 0;
        while (i < size) {
            zzt zzt = arrayList2.get(i);
            i++;
            zzt zzt2 = zzt;
            hashMap2.put(zzt2.zzfin, zzt2);
        }
        boolean z2 = false;
        boolean z3 = true;
        boolean z4 = false;
        for (Map.Entry<Api.zzc<?>, Api.zze> entry : map.entrySet()) {
            Api api2 = (Api) hashMap.get(entry.getKey());
            Api.zze value = entry.getValue();
            if (value.zzagg()) {
                z3 = z3;
                if (!this.zzfqa.get(api2).booleanValue()) {
                    z2 = true;
                    z4 = true;
                } else {
                    z4 = z4;
                    z2 = true;
                }
            } else {
                z2 = z2;
                z4 = z4;
                z3 = false;
            }
            zzz<?> zzz = new zzz<>(context, api2, looper, value, (zzt) hashMap2.get(api2), zzr, zza);
            this.zzfpy.put(entry.getKey(), zzz);
            if (value.zzaay()) {
                this.zzfpz.put(entry.getKey(), zzz);
            }
        }
        this.zzfqf = z2 && !z3 && !z4;
        this.zzfmi = zzbm.zzaiq();
    }

    /* access modifiers changed from: package-private */
    public static /* synthetic */ boolean zza(zzaa zzaa, boolean z) {
        zzaa.zzfqh = false;
        return false;
    }

    /* access modifiers changed from: private */
    public final boolean zza(zzz<?> zzz, ConnectionResult connectionResult) {
        return !connectionResult.isSuccess() && !connectionResult.hasResolution() && this.zzfqa.get(zzz.zzagl()).booleanValue() && zzz.zzahp().zzagg() && this.zzfqc.isUserResolvableError(connectionResult.getErrorCode());
    }

    private final boolean zzahq() {
        this.zzfps.lock();
        try {
            if (this.zzfqh && this.zzfqe) {
                for (Api.zzc<?> zzc : this.zzfpz.keySet()) {
                    ConnectionResult zzb = zzb(zzc);
                    if (zzb != null) {
                        if (!zzb.isSuccess()) {
                        }
                    }
                }
                this.zzfps.unlock();
                return true;
            }
            return false;
        } finally {
            this.zzfps.unlock();
        }
    }

    /* access modifiers changed from: private */
    public final void zzahr() {
        if (this.zzfpx == null) {
            this.zzfqb.zzfsc = Collections.emptySet();
            return;
        }
        HashSet hashSet = new HashSet(this.zzfpx.zzakv());
        Map<Api<?>, zzt> zzakx = this.zzfpx.zzakx();
        for (Api<?> api : zzakx.keySet()) {
            ConnectionResult connectionResult = getConnectionResult(api);
            if (connectionResult != null && connectionResult.isSuccess()) {
                hashSet.addAll(zzakx.get(api).zzehs);
            }
        }
        this.zzfqb.zzfsc = hashSet;
    }

    /* access modifiers changed from: private */
    public final void zzahs() {
        while (!this.zzfqg.isEmpty()) {
            zze((zzaa) this.zzfqg.remove());
        }
        this.zzfqb.zzj(null);
    }

    /* access modifiers changed from: private */
    public final ConnectionResult zzaht() {
        int i = 0;
        ConnectionResult connectionResult = null;
        ConnectionResult connectionResult2 = null;
        int i2 = 0;
        for (zzz<?> zzz : this.zzfpy.values()) {
            Api<?> zzagl = zzz.zzagl();
            ConnectionResult connectionResult3 = this.zzfqi.get(zzz.zzagn());
            if (!connectionResult3.isSuccess() && (!this.zzfqa.get(zzagl).booleanValue() || connectionResult3.hasResolution() || this.zzfqc.isUserResolvableError(connectionResult3.getErrorCode()))) {
                if (connectionResult3.getErrorCode() != 4 || !this.zzfqe) {
                    int priority = zzagl.zzagd().getPriority();
                    if (connectionResult == null || i > priority) {
                        connectionResult = connectionResult3;
                        i = priority;
                    }
                } else {
                    int priority2 = zzagl.zzagd().getPriority();
                    if (connectionResult2 == null || i2 > priority2) {
                        connectionResult2 = connectionResult3;
                        i2 = priority2;
                    }
                }
            }
        }
        return (connectionResult == null || connectionResult2 == null || i <= i2) ? connectionResult : connectionResult2;
    }

    private final ConnectionResult zzb(Api.zzc<?> zzc) {
        this.zzfps.lock();
        try {
            zzz<?> zzz = this.zzfpy.get(zzc);
            Map<zzh<?>, ConnectionResult> map = this.zzfqi;
            if (map != null && zzz != null) {
                return map.get(zzz.zzagn());
            }
            this.zzfps.unlock();
            return null;
        } finally {
            this.zzfps.unlock();
        }
    }

    private final <T extends zzm<? extends Result, ? extends Api.zzb>> boolean zzg(T t) {
        Api.zzc<?> zzagf = t.zzagf();
        ConnectionResult zzb = zzb(zzagf);
        if (zzb == null || zzb.getErrorCode() != 4) {
            return false;
        }
        t.zzu(new Status(4, null, this.zzfmi.zza(this.zzfpy.get(zzagf).zzagn(), System.identityHashCode(this.zzfqb))));
        return true;
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final ConnectionResult blockingConnect() {
        connect();
        while (isConnecting()) {
            try {
                this.zzfqd.await();
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
                return new ConnectionResult(15, null);
            }
        }
        if (isConnected()) {
            return ConnectionResult.zzfkr;
        }
        ConnectionResult connectionResult = this.zzfql;
        return connectionResult != null ? connectionResult : new ConnectionResult(13, null);
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final ConnectionResult blockingConnect(long j, TimeUnit timeUnit) {
        connect();
        long nanos = timeUnit.toNanos(j);
        while (isConnecting()) {
            if (nanos <= 0) {
                disconnect();
                return new ConnectionResult(14, null);
            }
            try {
                nanos = this.zzfqd.awaitNanos(nanos);
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
                return new ConnectionResult(15, null);
            }
            Thread.currentThread().interrupt();
            return new ConnectionResult(15, null);
        }
        if (isConnected()) {
            return ConnectionResult.zzfkr;
        }
        ConnectionResult connectionResult = this.zzfql;
        return connectionResult != null ? connectionResult : new ConnectionResult(13, null);
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final void connect() {
        this.zzfps.lock();
        try {
            if (!this.zzfqh) {
                this.zzfqh = true;
                this.zzfqi = null;
                this.zzfqj = null;
                this.zzfqk = null;
                this.zzfql = null;
                this.zzfmi.zzagz();
                this.zzfmi.zza(this.zzfpy.values()).addOnCompleteListener(new zzbha(this.zzall), new zzac(this));
            }
        } finally {
            this.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final void disconnect() {
        this.zzfps.lock();
        try {
            this.zzfqh = false;
            this.zzfqi = null;
            this.zzfqj = null;
            zzad zzad = this.zzfqk;
            if (zzad != null) {
                zzad.cancel();
                this.zzfqk = null;
            }
            this.zzfql = null;
            while (!this.zzfqg.isEmpty()) {
                zzm<?, ?> remove = this.zzfqg.remove();
                remove.zza((zzdm) null);
                remove.cancel();
            }
            this.zzfqd.signalAll();
        } finally {
            this.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final ConnectionResult getConnectionResult(Api<?> api) {
        return zzb(api.zzagf());
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final boolean isConnected() {
        boolean z;
        this.zzfps.lock();
        try {
            if (this.zzfqi != null) {
                if (this.zzfql == null) {
                    z = true;
                    return z;
                }
            }
            z = false;
            return z;
        } finally {
            this.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final boolean isConnecting() {
        boolean z;
        this.zzfps.lock();
        try {
            if (this.zzfqi == null) {
                if (this.zzfqh) {
                    z = true;
                    return z;
                }
            }
            z = false;
            return z;
        } finally {
            this.zzfps.unlock();
        }
    }

    /* JADX INFO: finally extract failed */
    @Override // com.google.android.gms.common.api.internal.zzcc
    public final boolean zza(zzcu zzcu) {
        this.zzfps.lock();
        try {
            if (!this.zzfqh || zzahq()) {
                this.zzfps.unlock();
                return false;
            }
            this.zzfmi.zzagz();
            this.zzfqk = new zzad(this, zzcu);
            this.zzfmi.zza(this.zzfpz.values()).addOnCompleteListener(new zzbha(this.zzall), this.zzfqk);
            this.zzfps.unlock();
            return true;
        } catch (Throwable th) {
            this.zzfps.unlock();
            throw th;
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final void zzags() {
        this.zzfps.lock();
        try {
            this.zzfmi.zzags();
            zzad zzad = this.zzfqk;
            if (zzad != null) {
                zzad.cancel();
                this.zzfqk = null;
            }
            if (this.zzfqj == null) {
                this.zzfqj = new ArrayMap(this.zzfpz.size());
            }
            ConnectionResult connectionResult = new ConnectionResult(4);
            for (zzz<?> zzz : this.zzfpz.values()) {
                this.zzfqj.put(zzz.zzagn(), connectionResult);
            }
            Map<zzh<?>, ConnectionResult> map = this.zzfqi;
            if (map != null) {
                map.putAll(this.zzfqj);
            }
        } finally {
            this.zzfps.unlock();
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final void zzahk() {
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final <A extends Api.zzb, R extends Result, T extends zzm<R, A>> T zzd(T t) {
        if (this.zzfqe && zzg((zzaa) t)) {
            return t;
        }
        if (!isConnected()) {
            this.zzfqg.add(t);
            return t;
        }
        this.zzfqb.zzfsh.zzb(t);
        return (T) this.zzfpy.get(t.zzagf()).zza((zzz<?>) t);
    }

    @Override // com.google.android.gms.common.api.internal.zzcc
    public final <A extends Api.zzb, T extends zzm<? extends Result, A>> T zze(T t) {
        Api.zzc<A> zzagf = t.zzagf();
        if (this.zzfqe && zzg((zzaa) t)) {
            return t;
        }
        this.zzfqb.zzfsh.zzb(t);
        return (T) this.zzfpy.get(zzagf).zzb((zzz<?>) t);
    }
}
