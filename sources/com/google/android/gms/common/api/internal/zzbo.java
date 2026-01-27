package com.google.android.gms.common.api.internal;

import android.os.Bundle;
import android.os.DeadObjectException;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Api.ApiOptions;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.common.internal.zzbz;
import com.google.android.gms.internal.zzcxd;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedList;
import java.util.Map;
import java.util.Queue;
import java.util.Set;

/* loaded from: classes.dex */
public final class zzbo<O extends Api.ApiOptions> implements GoogleApiClient.ConnectionCallbacks, GoogleApiClient.OnConnectionFailedListener, zzu {
    private final zzh<O> zzfmf;
    private final Api.zze zzfpv;
    private boolean zzfrw;
    final /* synthetic */ zzbm zzfti;
    private final Api.zzb zzftk;
    private final zzae zzftl;
    private final int zzfto;
    private final zzcv zzftp;
    private final Queue<zza> zzftj = new LinkedList();
    private final Set<zzj> zzftm = new HashSet();
    private final Map<zzck<?>, zzcr> zzftn = new HashMap();
    private ConnectionResult zzftq = null;

    public zzbo(zzbm zzbm, GoogleApi<O> googleApi) {
        this.zzfti = zzbm;
        Api.zze zza = googleApi.zza(zzbm.mHandler.getLooper(), this);
        this.zzfpv = zza;
        if (zza instanceof zzbz) {
            this.zzftk = zzbz.zzals();
        } else {
            this.zzftk = zza;
        }
        this.zzfmf = googleApi.zzagn();
        this.zzftl = new zzae();
        this.zzfto = googleApi.getInstanceId();
        if (zza.zzaay()) {
            this.zzftp = googleApi.zza(zzbm.mContext, zzbm.mHandler);
        } else {
            this.zzftp = null;
        }
    }

    /* access modifiers changed from: private */
    public final void zzaiw() {
        zzaiz();
        zzi(ConnectionResult.zzfkr);
        zzajb();
        for (zzcr zzcr : this.zzftn.values()) {
            try {
                zzcr.zzfnq.zzb(this.zzftk, new TaskCompletionSource<>());
            } catch (DeadObjectException unused) {
                onConnectionSuspended(1);
                this.zzfpv.disconnect();
            } catch (RemoteException unused2) {
            }
        }
        while (this.zzfpv.isConnected() && !this.zzftj.isEmpty()) {
            zzb(this.zzftj.remove());
        }
        zzajc();
    }

    /* access modifiers changed from: private */
    public final void zzaix() {
        zzaiz();
        this.zzfrw = true;
        this.zzftl.zzahw();
        this.zzfti.mHandler.sendMessageDelayed(Message.obtain(this.zzfti.mHandler, 9, this.zzfmf), this.zzfti.zzfry);
        this.zzfti.mHandler.sendMessageDelayed(Message.obtain(this.zzfti.mHandler, 11, this.zzfmf), this.zzfti.zzfrx);
        this.zzfti.zzftc = -1;
    }

    private final void zzajb() {
        if (this.zzfrw) {
            this.zzfti.mHandler.removeMessages(11, this.zzfmf);
            this.zzfti.mHandler.removeMessages(9, this.zzfmf);
            this.zzfrw = false;
        }
    }

    private final void zzajc() {
        this.zzfti.mHandler.removeMessages(12, this.zzfmf);
        this.zzfti.mHandler.sendMessageDelayed(this.zzfti.mHandler.obtainMessage(12, this.zzfmf), this.zzfti.zzfta);
    }

    private final void zzb(zza zza) {
        zza.zza(this.zzftl, zzaay());
        try {
            zza.zza((zzbo<?>) this);
        } catch (DeadObjectException unused) {
            onConnectionSuspended(1);
            this.zzfpv.disconnect();
        }
    }

    private final void zzi(ConnectionResult connectionResult) {
        for (zzj zzj : this.zzftm) {
            String str = null;
            if (connectionResult == ConnectionResult.zzfkr) {
                str = this.zzfpv.zzagi();
            }
            zzj.zza(this.zzfmf, connectionResult, str);
        }
        this.zzftm.clear();
    }

    public final void connect() {
        zzbq.zza(this.zzfti.mHandler);
        if (!this.zzfpv.isConnected() && !this.zzfpv.isConnecting()) {
            if (this.zzfpv.zzagg() && this.zzfti.zzftc != 0) {
                zzbm zzbm = this.zzfti;
                zzbm.zzftc = zzbm.zzfmy.isGooglePlayServicesAvailable(this.zzfti.mContext);
                if (this.zzfti.zzftc != 0) {
                    onConnectionFailed(new ConnectionResult(this.zzfti.zzftc, null));
                    return;
                }
            }
            zzbu zzbu = new zzbu(this.zzfti, this.zzfpv, this.zzfmf);
            if (this.zzfpv.zzaay()) {
                this.zzftp.zza(zzbu);
            }
            this.zzfpv.zza(zzbu);
        }
    }

    public final int getInstanceId() {
        return this.zzfto;
    }

    /* access modifiers changed from: package-private */
    public final boolean isConnected() {
        return this.zzfpv.isConnected();
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.ConnectionCallbacks
    public final void onConnected(Bundle bundle) {
        if (Looper.myLooper() == this.zzfti.mHandler.getLooper()) {
            zzaiw();
        } else {
            this.zzfti.mHandler.post(new zzbp(this));
        }
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.OnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        zzbq.zza(this.zzfti.mHandler);
        zzcv zzcv = this.zzftp;
        if (zzcv != null) {
            zzcv.zzajq();
        }
        zzaiz();
        this.zzfti.zzftc = -1;
        zzi(connectionResult);
        if (connectionResult.getErrorCode() == 4) {
            zzw(zzbm.zzfsz);
        } else if (this.zzftj.isEmpty()) {
            this.zzftq = connectionResult;
        } else {
            synchronized (zzbm.sLock) {
                if (this.zzfti.zzftf != null && this.zzfti.zzftg.contains(this.zzfmf)) {
                    this.zzfti.zzftf.zzb(connectionResult, this.zzfto);
                } else if (!this.zzfti.zzc(connectionResult, this.zzfto)) {
                    if (connectionResult.getErrorCode() == 18) {
                        this.zzfrw = true;
                    }
                    if (this.zzfrw) {
                        this.zzfti.mHandler.sendMessageDelayed(Message.obtain(this.zzfti.mHandler, 9, this.zzfmf), this.zzfti.zzfry);
                        return;
                    }
                    String zzagy = this.zzfmf.zzagy();
                    zzw(new Status(17, new StringBuilder(String.valueOf(zzagy).length() + 38).append("API: ").append(zzagy).append(" is not available on this device.").toString()));
                }
            }
        }
    }

    @Override // com.google.android.gms.common.api.GoogleApiClient.ConnectionCallbacks
    public final void onConnectionSuspended(int i) {
        if (Looper.myLooper() == this.zzfti.mHandler.getLooper()) {
            zzaix();
        } else {
            this.zzfti.mHandler.post(new zzbq(this));
        }
    }

    public final void resume() {
        zzbq.zza(this.zzfti.mHandler);
        if (this.zzfrw) {
            connect();
        }
    }

    public final void signOut() {
        zzbq.zza(this.zzfti.mHandler);
        zzw(zzbm.zzfsy);
        this.zzftl.zzahv();
        for (zzck zzck : (zzck[]) this.zzftn.keySet().toArray(new zzck[this.zzftn.size()])) {
            zza(new zzf(zzck, new TaskCompletionSource()));
        }
        zzi(new ConnectionResult(4));
        if (this.zzfpv.isConnected()) {
            this.zzfpv.zza(new zzbs(this));
        }
    }

    @Override // com.google.android.gms.common.api.internal.zzu
    public final void zza(ConnectionResult connectionResult, Api<?> api, boolean z) {
        if (Looper.myLooper() == this.zzfti.mHandler.getLooper()) {
            onConnectionFailed(connectionResult);
        } else {
            this.zzfti.mHandler.post(new zzbr(this, connectionResult));
        }
    }

    public final void zza(zza zza) {
        zzbq.zza(this.zzfti.mHandler);
        if (this.zzfpv.isConnected()) {
            zzb(zza);
            zzajc();
            return;
        }
        this.zzftj.add(zza);
        ConnectionResult connectionResult = this.zzftq;
        if (connectionResult == null || !connectionResult.hasResolution()) {
            connect();
        } else {
            onConnectionFailed(this.zzftq);
        }
    }

    public final void zza(zzj zzj) {
        zzbq.zza(this.zzfti.mHandler);
        this.zzftm.add(zzj);
    }

    public final boolean zzaay() {
        return this.zzfpv.zzaay();
    }

    public final Api.zze zzahp() {
        return this.zzfpv;
    }

    public final void zzaij() {
        zzbq.zza(this.zzfti.mHandler);
        if (this.zzfrw) {
            zzajb();
            zzw(this.zzfti.zzfmy.isGooglePlayServicesAvailable(this.zzfti.mContext) == 18 ? new Status(8, "Connection timed out while waiting for Google Play services update to complete.") : new Status(8, "API failed to connect while resuming due to an unknown error."));
            this.zzfpv.disconnect();
        }
    }

    public final Map<zzck<?>, zzcr> zzaiy() {
        return this.zzftn;
    }

    public final void zzaiz() {
        zzbq.zza(this.zzfti.mHandler);
        this.zzftq = null;
    }

    public final ConnectionResult zzaja() {
        zzbq.zza(this.zzfti.mHandler);
        return this.zzftq;
    }

    public final void zzajd() {
        zzbq.zza(this.zzfti.mHandler);
        if (this.zzfpv.isConnected() && this.zzftn.size() == 0) {
            if (this.zzftl.zzahu()) {
                zzajc();
            } else {
                this.zzfpv.disconnect();
            }
        }
    }

    /* access modifiers changed from: package-private */
    public final zzcxd zzaje() {
        zzcv zzcv = this.zzftp;
        if (zzcv == null) {
            return null;
        }
        return zzcv.zzaje();
    }

    public final void zzh(ConnectionResult connectionResult) {
        zzbq.zza(this.zzfti.mHandler);
        this.zzfpv.disconnect();
        onConnectionFailed(connectionResult);
    }

    public final void zzw(Status status) {
        zzbq.zza(this.zzfti.mHandler);
        for (zza zza : this.zzftj) {
            zza.zzs(status);
        }
        this.zzftj.clear();
    }
}
