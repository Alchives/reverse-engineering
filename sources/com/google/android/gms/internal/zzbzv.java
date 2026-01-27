package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.common.api.Result;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.fitness.request.zzbb;
import com.google.android.gms.fitness.result.SessionStopResult;
import java.util.Collections;

/* loaded from: classes.dex */
final class zzbzv extends zzbwq<SessionStopResult> {
    private /* synthetic */ String val$name = null;
    private /* synthetic */ String zzhfp;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbzv(zzbzt zzbzt, GoogleApiClient googleApiClient, String str, String str2) {
        super(googleApiClient);
        this.zzhfp = str2;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbwn zzbwn) throws RemoteException {
        ((zzbxu) zzbwn.zzakn()).zza(new zzbb(this.val$name, this.zzhfp, new zzcab(this, null)));
    }

    /* access modifiers changed from: protected */
    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ Result zzb(Status status) {
        return new SessionStopResult(status, Collections.emptyList());
    }
}
