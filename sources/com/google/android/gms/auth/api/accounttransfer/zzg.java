package com.google.android.gms.auth.api.accounttransfer;

import android.os.RemoteException;
import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;
import com.google.android.gms.internal.zzauz;
import com.google.android.gms.internal.zzavd;

/* loaded from: classes.dex */
final class zzg extends AccountTransferClient.zzb<DeviceMetaData> {
    private /* synthetic */ zzauz zzeds;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzg(AccountTransferClient accountTransferClient, zzauz zzauz) {
        super(null);
        this.zzeds = zzauz;
    }

    @Override // com.google.android.gms.auth.api.accounttransfer.AccountTransferClient.zzb
    protected final void zza(zzavd zzavd) throws RemoteException {
        zzavd.zza(new zzh(this, this), this.zzeds);
    }
}
