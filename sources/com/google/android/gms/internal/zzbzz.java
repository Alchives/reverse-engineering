package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.request.zzbd;

/* loaded from: classes.dex */
final class zzbzz extends zzbws {
    private /* synthetic */ PendingIntent zzhfm;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzz(zzbzt zzbzt, GoogleApiClient googleApiClient, PendingIntent pendingIntent) {
        super(googleApiClient);
        this.zzhfm = pendingIntent;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwn zzbwn) throws RemoteException {
        ((zzbxu) zzbwn.zzakn()).zza(new zzbd(this.zzhfm, new zzcac(this)));
    }
}
