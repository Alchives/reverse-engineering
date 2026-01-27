package com.google.android.gms.common.api.internal;

import android.os.Looper;
import android.util.Log;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.PendingResult;
import com.google.android.gms.common.api.Releasable;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.ResultCallback;
import com.google.android.gms.common.api.ResultCallbacks;
import com.google.android.gms.common.api.ResultTransform;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.TransformedResult;
import com.google.android.gms.common.internal.zzbq;
import java.lang.ref.WeakReference;

/* loaded from: classes.dex */
public final class zzdg<R extends Result> extends TransformedResult<R> implements ResultCallback<R> {
    private final WeakReference<GoogleApiClient> zzfow;
    private final zzdi zzfvc;
    private ResultTransform<? super R, ? extends Result> zzfux = null;
    private zzdg<? extends Result> zzfuy = null;
    private volatile ResultCallbacks<? super R> zzfuz = null;
    private PendingResult<R> zzfva = null;
    private final Object zzfou = new Object();
    private Status zzfvb = null;
    private boolean zzfvd = false;

    public zzdg(WeakReference<GoogleApiClient> weakReference) {
        zzbq.checkNotNull(weakReference, "GoogleApiClient reference must not be null");
        this.zzfow = weakReference;
        GoogleApiClient googleApiClient = weakReference.get();
        this.zzfvc = new zzdi(this, googleApiClient != null ? googleApiClient.getLooper() : Looper.getMainLooper());
    }

    private final void zzajr() {
        if (this.zzfux != null || this.zzfuz != null) {
            GoogleApiClient googleApiClient = this.zzfow.get();
            if (!(this.zzfvd || this.zzfux == null || googleApiClient == null)) {
                googleApiClient.zza(this);
                this.zzfvd = true;
            }
            Status status = this.zzfvb;
            if (status != null) {
                zzx(status);
                return;
            }
            PendingResult<R> pendingResult = this.zzfva;
            if (pendingResult != null) {
                pendingResult.setResultCallback(this);
            }
        }
    }

    private final boolean zzajt() {
        return (this.zzfuz == null || this.zzfow.get() == null) ? false : true;
    }

    /* access modifiers changed from: private */
    public static void zzd(Result result) {
        if (result instanceof Releasable) {
            try {
                ((Releasable) result).release();
            } catch (RuntimeException e) {
                String valueOf = String.valueOf(result);
                Log.w("TransformedResultImpl", new StringBuilder(String.valueOf(valueOf).length() + 18).append("Unable to release ").append(valueOf).toString(), e);
            }
        }
    }

    /* access modifiers changed from: private */
    public final void zzd(Status status) {
        synchronized (this.zzfou) {
            this.zzfvb = status;
            zzx(status);
        }
    }

    private final void zzx(Status status) {
        synchronized (this.zzfou) {
            ResultTransform<? super R, ? extends Result> resultTransform = this.zzfux;
            if (resultTransform != null) {
                Status onFailure = resultTransform.onFailure(status);
                zzbq.checkNotNull(onFailure, "onFailure must not return null");
                this.zzfuy.zzd(onFailure);
            } else if (zzajt()) {
                this.zzfuz.onFailure(status);
            }
        }
    }

    @Override // com.google.android.gms.common.api.TransformedResult
    public final void andFinally(ResultCallbacks<? super R> resultCallbacks) {
        synchronized (this.zzfou) {
            boolean z = true;
            zzbq.zza(this.zzfuz == null, "Cannot call andFinally() twice.");
            if (this.zzfux != null) {
                z = false;
            }
            zzbq.zza(z, "Cannot call then() and andFinally() on the same TransformedResult.");
            this.zzfuz = resultCallbacks;
            zzajr();
        }
    }

    @Override // com.google.android.gms.common.api.ResultCallback
    public final void onResult(R r) {
        synchronized (this.zzfou) {
            if (!r.getStatus().isSuccess()) {
                zzd(r.getStatus());
                zzd(r);
            } else if (this.zzfux != null) {
                zzcs.zzaip().submit(new zzdh(this, r));
            } else if (zzajt()) {
                this.zzfuz.onSuccess(r);
            }
        }
    }

    @Override // com.google.android.gms.common.api.TransformedResult
    public final <S extends Result> TransformedResult<S> then(ResultTransform<? super R, ? extends S> resultTransform) {
        zzdg<? extends Result> zzdg;
        synchronized (this.zzfou) {
            boolean z = true;
            zzbq.zza(this.zzfux == null, "Cannot call then() twice.");
            if (this.zzfuz != null) {
                z = false;
            }
            zzbq.zza(z, "Cannot call then() and andFinally() on the same TransformedResult.");
            this.zzfux = resultTransform;
            zzdg = new zzdg<>(this.zzfow);
            this.zzfuy = zzdg;
            zzajr();
        }
        return zzdg;
    }

    /* JADX DEBUG: Multi-variable search result rejected for r2v0, resolved type: com.google.android.gms.common.api.PendingResult<?> */
    /* JADX WARN: Multi-variable type inference failed */
    public final void zza(PendingResult<?> pendingResult) {
        synchronized (this.zzfou) {
            this.zzfva = pendingResult;
            zzajr();
        }
    }

    /* access modifiers changed from: package-private */
    public final void zzajs() {
        this.zzfuz = null;
    }
}
