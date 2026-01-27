package com.google.android.gms.auth.api.accounttransfer;

import android.os.RemoteException;
import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;
import com.google.android.gms.internal.zzavd;
import com.google.android.gms.internal.zzavj;

/* loaded from: classes.dex */
final class zzd extends AccountTransferClient.zzc {
    private /* synthetic */ zzavj zzedp;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzd(AccountTransferClient accountTransferClient, zzavj zzavj) {
        super(null);
        this.zzedp = zzavj;
    }

    @Override // com.google.android.gms.auth.api.accounttransfer.AccountTransferClient.zzb
    protected final void zza(zzavd zzavd) throws RemoteException {
        zzavd.zza(this.zzedy, this.zzedp);
    }
}
