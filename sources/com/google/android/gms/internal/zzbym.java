package com.google.android.gms.internal;

import android.os.RemoteException;
import com.google.android.gms.common.api.GoogleApiClient;
import com.google.android.gms.fitness.data.BleDevice;
import com.google.android.gms.fitness.request.zze;

/* loaded from: classes.dex */
final class zzbym extends zzbvj {
    private /* synthetic */ BleDevice zzher;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzbym(zzbyi zzbyi, GoogleApiClient googleApiClient, BleDevice bleDevice) {
        super(googleApiClient);
        this.zzher = bleDevice;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Api$zzb] */
    @Override // com.google.android.gms.common.api.internal.zzm
    protected final /* synthetic */ void zza(zzbve zzbve) throws RemoteException {
        ((zzbxi) zzbve.zzakn()).zza(new zze(this.zzher.getAddress(), this.zzher, new zzcac(this)));
    }
}
