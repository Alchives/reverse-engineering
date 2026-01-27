package com.google.android.gms.common.api.internal;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import android.util.Log;
import android.util.Pair;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Releasable;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.ResultCallback;
import com.google.android.gms.common.api.ResultTransform;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.TransformedResult;
import com.google.android.gms.common.internal.zzaq;
import com.google.android.gms.common.internal.zzbq;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/* loaded from: classes.dex */
public abstract class BasePendingResult<R extends Result> extends PendingResult<R> {
    static final ThreadLocal<Boolean> zzfot = new zzs();
    private zzb mResultGuardian;
    private Status mStatus;
    private boolean zzan;
    private final CountDownLatch zzapd;
    private R zzfne;
    private final Object zzfou;
    private zza<R> zzfov;
    private WeakReference<GoogleApiClient> zzfow;
    private final ArrayList<PendingResult.zza> zzfox;
    private ResultCallback<? super R> zzfoy;
    private final AtomicReference<zzdm> zzfoz;
    private volatile boolean zzfpa;
    private boolean zzfpb;
    private zzaq zzfpc;
    private volatile zzdg<R> zzfpd;
    private boolean zzfpe;

    /* loaded from: classes.dex */
    public static class zza<R extends Result> extends Handler {
        public zza() {
            this(Looper.getMainLooper());
        }

        public zza(Looper looper) {
            super(looper);
        }

        /* JADX DEBUG: Multi-variable search result rejected for r0v2, resolved type: com.google.android.gms.common.api.ResultCallback */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            int i = message.what;
            if (i == 1) {
                Pair pair = (Pair) message.obj;
                ResultCallback resultCallback = (ResultCallback) pair.first;
                Result result = (Result) pair.second;
                try {
                    resultCallback.onResult(result);
                } catch (RuntimeException e) {
                    BasePendingResult.zzd(result);
                    throw e;
                }
            } else if (i != 2) {
                Log.wtf("BasePendingResult", new StringBuilder(45).append("Don't know how to handle message: ").append(message.what).toString(), new Exception());
            } else {
                ((BasePendingResult) message.obj).zzv(Status.zzfnl);
            }
        }

        public final void zza(ResultCallback<? super R> resultCallback, R r) {
            sendMessage(obtainMessage(1, new Pair(resultCallback, r)));
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public final class zzb {
        private zzb() {
        }

        /* synthetic */ zzb(BasePendingResult basePendingResult, zzs zzs) {
            this();
        }

        protected final void finalize() throws Throwable {
            BasePendingResult.zzd(BasePendingResult.this.zzfne);
            super.finalize();
        }
    }

    @Deprecated
    BasePendingResult() {
        this.zzfou = new Object();
        this.zzapd = new CountDownLatch(1);
        this.zzfox = new ArrayList<>();
        this.zzfoz = new AtomicReference<>();
        this.zzfpe = false;
        this.zzfov = new zza<>(Looper.getMainLooper());
        this.zzfow = new WeakReference<>(null);
    }

    /* access modifiers changed from: protected */
    @Deprecated
    public BasePendingResult(Looper looper) {
        this.zzfou = new Object();
        this.zzapd = new CountDownLatch(1);
        this.zzfox = new ArrayList<>();
        this.zzfoz = new AtomicReference<>();
        this.zzfpe = false;
        this.zzfov = new zza<>(looper);
        this.zzfow = new WeakReference<>(null);
    }

    /* access modifiers changed from: protected */
    public BasePendingResult(GoogleApiClient googleApiClient) {
        this.zzfou = new Object();
        this.zzapd = new CountDownLatch(1);
        this.zzfox = new ArrayList<>();
        this.zzfoz = new AtomicReference<>();
        this.zzfpe = false;
        this.zzfov = new zza<>(googleApiClient != null ? googleApiClient.getLooper() : Looper.getMainLooper());
        this.zzfow = new WeakReference<>(googleApiClient);
    }

    private final R get() {
        R r;
        synchronized (this.zzfou) {
            zzbq.zza(!this.zzfpa, "Result has already been consumed.");
            zzbq.zza(isReady(), "Result is not ready.");
            r = this.zzfne;
            this.zzfne = null;
            this.zzfoy = null;
            this.zzfpa = true;
        }
        zzdm andSet = this.zzfoz.getAndSet(null);
        if (andSet != null) {
            andSet.zzc(this);
        }
        return r;
    }

    private final void zzc(R r) {
        this.zzfne = r;
        this.zzfpc = null;
        this.zzapd.countDown();
        this.mStatus = this.zzfne.getStatus();
        if (this.zzan) {
            this.zzfoy = null;
        } else if (this.zzfoy != null) {
            this.zzfov.removeMessages(2);
            this.zzfov.zza(this.zzfoy, get());
        } else if (this.zzfne instanceof Releasable) {
            this.mResultGuardian = new zzb(this, null);
        }
        ArrayList<PendingResult.zza> arrayList = this.zzfox;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            PendingResult.zza zza2 = arrayList.get(i);
            i++;
            zza2.zzr(this.mStatus);
        }
        this.zzfox.clear();
    }

    public static void zzd(Result result) {
        if (result instanceof Releasable) {
            try {
                ((Releasable) result).release();
            } catch (RuntimeException e) {
                String valueOf = String.valueOf(result);
                Log.w("BasePendingResult", new StringBuilder(String.valueOf(valueOf).length() + 18).append("Unable to release ").append(valueOf).toString(), e);
            }
        }
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public final R await() {
        zzbq.zzgn("await must not be called on the UI thread");
        boolean z = true;
        zzbq.zza(!this.zzfpa, "Result has already been consumed");
        if (this.zzfpd != null) {
            z = false;
        }
        zzbq.zza(z, "Cannot await if then() has been called.");
        try {
            this.zzapd.await();
        } catch (InterruptedException unused) {
            zzv(Status.zzfnj);
        }
        zzbq.zza(isReady(), "Result is not ready.");
        return get();
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public final R await(long j, TimeUnit timeUnit) {
        if (j > 0) {
            zzbq.zzgn("await must not be called on the UI thread when time is greater than zero.");
        }
        boolean z = true;
        zzbq.zza(!this.zzfpa, "Result has already been consumed.");
        if (this.zzfpd != null) {
            z = false;
        }
        zzbq.zza(z, "Cannot await if then() has been called.");
        try {
            if (!this.zzapd.await(j, timeUnit)) {
                zzv(Status.zzfnl);
            }
        } catch (InterruptedException unused) {
            zzv(Status.zzfnj);
        }
        zzbq.zza(isReady(), "Result is not ready.");
        return get();
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public void cancel() {
        synchronized (this.zzfou) {
            if (!this.zzan && !this.zzfpa) {
                zzaq zzaq = this.zzfpc;
                if (zzaq != null) {
                    try {
                        zzaq.cancel();
                    } catch (RemoteException unused) {
                    }
                }
                zzd(this.zzfne);
                this.zzan = true;
                zzc(zzb(Status.zzfnm));
            }
        }
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public boolean isCanceled() {
        boolean z;
        synchronized (this.zzfou) {
            z = this.zzan;
        }
        return z;
    }

    public final boolean isReady() {
        return this.zzapd.getCount() == 0;
    }

    public final void setResult(R r) {
        synchronized (this.zzfou) {
            if (this.zzfpb || this.zzan) {
                zzd(r);
                return;
            }
            isReady();
            boolean z = true;
            zzbq.zza(!isReady(), "Results have already been set");
            if (this.zzfpa) {
                z = false;
            }
            zzbq.zza(z, "Result has already been consumed");
            zzc(r);
        }
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public final void setResultCallback(ResultCallback<? super R> resultCallback) {
        synchronized (this.zzfou) {
            if (resultCallback == null) {
                this.zzfoy = null;
                return;
            }
            boolean z = true;
            zzbq.zza(!this.zzfpa, "Result has already been consumed.");
            if (this.zzfpd != null) {
                z = false;
            }
            zzbq.zza(z, "Cannot set callbacks if then() has been called.");
            if (!isCanceled()) {
                if (isReady()) {
                    this.zzfov.zza(resultCallback, get());
                } else {
                    this.zzfoy = resultCallback;
                }
            }
        }
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public final void setResultCallback(ResultCallback<? super R> resultCallback, long j, TimeUnit timeUnit) {
        synchronized (this.zzfou) {
            if (resultCallback == null) {
                this.zzfoy = null;
                return;
            }
            boolean z = true;
            zzbq.zza(!this.zzfpa, "Result has already been consumed.");
            if (this.zzfpd != null) {
                z = false;
            }
            zzbq.zza(z, "Cannot set callbacks if then() has been called.");
            if (!isCanceled()) {
                if (isReady()) {
                    this.zzfov.zza(resultCallback, get());
                } else {
                    this.zzfoy = resultCallback;
                    zza<R> zza2 = this.zzfov;
                    zza2.sendMessageDelayed(zza2.obtainMessage(2, this), timeUnit.toMillis(j));
                }
            }
        }
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public <S extends Result> TransformedResult<S> then(ResultTransform<? super R, ? extends S> resultTransform) {
        TransformedResult<S> then;
        zzbq.zza(!this.zzfpa, "Result has already been consumed.");
        synchronized (this.zzfou) {
            boolean z = false;
            zzbq.zza(this.zzfpd == null, "Cannot call then() twice.");
            zzbq.zza(this.zzfoy == null, "Cannot call then() if callbacks are set.");
            if (!this.zzan) {
                z = true;
            }
            zzbq.zza(z, "Cannot call then() if result was canceled.");
            this.zzfpe = true;
            this.zzfpd = new zzdg<>(this.zzfow);
            then = this.zzfpd.then(resultTransform);
            if (isReady()) {
                this.zzfov.zza(this.zzfpd, get());
            } else {
                this.zzfoy = this.zzfpd;
            }
        }
        return then;
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public final void zza(PendingResult.zza zza2) {
        zzbq.checkArgument(zza2 != null, "Callback cannot be null.");
        synchronized (this.zzfou) {
            if (isReady()) {
                zza2.zzr(this.mStatus);
            } else {
                this.zzfox.add(zza2);
            }
        }
    }

    public final void zza(zzdm zzdm) {
        this.zzfoz.set(zzdm);
    }

    protected final void zza(zzaq zzaq) {
        synchronized (this.zzfou) {
            this.zzfpc = zzaq;
        }
    }

    @Override // com.google.android.gms.common.api.PendingResult
    public final Integer zzagv() {
        return null;
    }

    public final boolean zzahh() {
        boolean isCanceled;
        synchronized (this.zzfou) {
            if (this.zzfow.get() == null || !this.zzfpe) {
                cancel();
            }
            isCanceled = isCanceled();
        }
        return isCanceled;
    }

    public final void zzahi() {
        this.zzfpe = this.zzfpe || zzfot.get().booleanValue();
    }

    /* access modifiers changed from: protected */
    public abstract R zzb(Status status);

    public final void zzv(Status status) {
        synchronized (this.zzfou) {
            if (!isReady()) {
                setResult(zzb(status));
                this.zzfpb = true;
            }
        }
    }
}
