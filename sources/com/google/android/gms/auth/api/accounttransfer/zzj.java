package com.google.android.gms.auth.api.accounttransfer;

import android.os.RemoteException;
import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;
import com.google.android.gms.internal.zzavd;
import com.google.android.gms.internal.zzavf;

/* loaded from: classes.dex */
final class zzj extends AccountTransferClient.zzc {
    private /* synthetic */ zzavf zzedv;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzj(AccountTransferClient accountTransferClient, zzavf zzavf) {
        super(null);
        this.zzedv = zzavf;
    }

    @Override // com.google.android.gms.auth.api.accounttransfer.AccountTransferClient.zzb
    protected final void zza(zzavd zzavd) throws RemoteException {
        zzavd.zza(this.zzedy, this.zzedv);
    }
}
