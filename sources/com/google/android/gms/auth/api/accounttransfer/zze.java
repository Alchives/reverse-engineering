package com.google.android.gms.auth.api.accounttransfer;

import android.os.RemoteException;
import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;
import com.google.android.gms.internal.zzavd;
import com.google.android.gms.internal.zzavh;

/* loaded from: classes.dex */
final class zze extends AccountTransferClient.zzb<byte[]> {
    private /* synthetic */ zzavh zzedq;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zze(AccountTransferClient accountTransferClient, zzavh zzavh) {
        super(null);
        this.zzedq = zzavh;
    }

    @Override // com.google.android.gms.auth.api.accounttransfer.AccountTransferClient.zzb
    protected final void zza(zzavd zzavd) throws RemoteException {
        zzavd.zza(new zzf(this, this), this.zzedq);
    }
}
