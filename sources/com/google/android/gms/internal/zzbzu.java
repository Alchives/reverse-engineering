package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.data.Session;
import com.google.android.gms.fitness.request.zzaz;

/* loaded from: classes.dex */
final class zzbzu extends zzbws {
    private /* synthetic */ Session zzhfo;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzu(zzbzt zzbzt, GoogleApiClient googleApiClient, Session session) {
        super(googleApiClient);
        this.zzhfo = session;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwn zzbwn) throws RemoteException {
        ((zzbxu) zzbwn.zzakn()).zza(new zzaz(this.zzhfo, new zzcac(this)));
    }
}
