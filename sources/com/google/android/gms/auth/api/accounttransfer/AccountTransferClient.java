package com.google.android.gms.auth.api.accounttransfer;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzdd;
import com.google.android.gms.common.api.internal.zzg;
import com.google.android.gms.common.api.zzd;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.internal.zzauw;
import com.google.android.gms.internal.zzauy;
import com.google.android.gms.internal.zzauz;
import com.google.android.gms.internal.zzavc;
import com.google.android.gms.internal.zzavd;
import com.google.android.gms.internal.zzavf;
import com.google.android.gms.internal.zzavh;
import com.google.android.gms.internal.zzavj;
import com.google.android.gms.internal.zzavl;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;

/* loaded from: classes.dex */
public class AccountTransferClient extends GoogleApi<zzo> {
    private static final Api.zzf<zzauy> zzedk;
    private static final Api.zza<zzauy, zzo> zzedl;
    private static final Api<zzo> zzedm;

    /* loaded from: classes.dex */
    static class zza<T> extends zzauw {
        private zzb<T> zzedw;

        public zza(zzb<T> zzb) {
            this.zzedw = zzb;
        }

        @Override // com.google.android.gms.internal.zzauw, com.google.android.gms.internal.zzavb
        public final void onFailure(Status status) {
            this.zzedw.zzd(status);
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static abstract class zzb<T> extends zzdd<zzauy, T> {
        private TaskCompletionSource<T> zzedx;

        private zzb() {
        }

        /* access modifiers changed from: package-private */
        public /* synthetic */ zzb(zzc zzc) {
            this();
        }

        /* access modifiers changed from: protected */
        public final void setResult(T t) {
            this.zzedx.setResult(t);
        }

        /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb, com.google.android.gms.tasks.TaskCompletionSource] */
        /* access modifiers changed from: protected */
        @Override // com.google.android.gms.common.api.internal.zzdd
        public final /* synthetic */ void zza(zzauy zzauy, TaskCompletionSource taskCompletionSource) throws RemoteException {
            this.zzedx = taskCompletionSource;
            zza((zzavd) zzauy.zzakn());
        }

        protected abstract void zza(zzavd zzavd) throws RemoteException;

        /* access modifiers changed from: protected */
        public final void zzd(Status status) {
            AccountTransferClient.zza(this.zzedx, status);
        }
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static abstract class zzc extends zzb<Void> {
        zzavc zzedy;

        private zzc() {
            super(null);
            this.zzedy = new zzk(this);
        }

        /* access modifiers changed from: package-private */
        public /* synthetic */ zzc(zzc zzc) {
            this();
        }
    }

    static {
        Api.zzf<zzauy> zzf = new Api.zzf<>();
        zzedk = zzf;
        zzc zzc2 = new zzc();
        zzedl = zzc2;
        zzedm = new Api<>("AccountTransfer.ACCOUNT_TRANSFER_API", zzc2, zzf);
    }

    /* access modifiers changed from: package-private */
    public AccountTransferClient(Activity activity) {
        super(activity, (Api<Api.ApiOptions>) zzedm, (Api.ApiOptions) null, new zzd().zza(new zzg()).zzagq());
    }

    /* access modifiers changed from: package-private */
    public AccountTransferClient(Context context) {
        super(context, zzedm, (Api.ApiOptions) null, new zzd().zza(new zzg()).zzagq());
    }

    /* access modifiers changed from: private */
    public static void zza(TaskCompletionSource taskCompletionSource, Status status) {
        String valueOf = String.valueOf(status.zzagx());
        taskCompletionSource.setException(new zzl(valueOf.length() != 0 ? "Exception with Status code=".concat(valueOf) : new String("Exception with Status code=")));
    }

    /* JADX DEBUG: Type inference failed for r2v2. Raw type applied. Possible types: com.google.android.gms.tasks.Task<TResult>, com.google.android.gms.tasks.Task<com.google.android.gms.auth.api.accounttransfer.DeviceMetaData> */
    public Task<DeviceMetaData> getDeviceMetaData(String str) {
        zzbq.checkNotNull(str);
        return zza(new zzg(this, new zzauz(str)));
    }

    /* JADX DEBUG: Type inference failed for r2v2. Raw type applied. Possible types: com.google.android.gms.tasks.Task<TResult>, com.google.android.gms.tasks.Task<java.lang.Void> */
    public Task<Void> notifyCompletion(String str, int i) {
        zzbq.checkNotNull(str);
        return zzb(new zzj(this, new zzavf(str, i)));
    }

    /* JADX DEBUG: Type inference failed for r2v2. Raw type applied. Possible types: com.google.android.gms.tasks.Task<TResult>, com.google.android.gms.tasks.Task<byte[]> */
    public Task<byte[]> retrieveData(String str) {
        zzbq.checkNotNull(str);
        return zza(new zze(this, new zzavh(str)));
    }

    /* JADX DEBUG: Type inference failed for r2v2. Raw type applied. Possible types: com.google.android.gms.tasks.Task<TResult>, com.google.android.gms.tasks.Task<java.lang.Void> */
    public Task<Void> sendData(String str, byte[] bArr) {
        zzbq.checkNotNull(str);
        zzbq.checkNotNull(bArr);
        return zzb(new zzd(this, new zzavj(str, bArr)));
    }

    /* JADX DEBUG: Type inference failed for r2v2. Raw type applied. Possible types: com.google.android.gms.tasks.Task<TResult>, com.google.android.gms.tasks.Task<java.lang.Void> */
    public Task<Void> showUserChallenge(String str, PendingIntent pendingIntent) {
        zzbq.checkNotNull(str);
        zzbq.checkNotNull(pendingIntent);
        return zzb(new zzi(this, new zzavl(str, pendingIntent)));
    }
}
