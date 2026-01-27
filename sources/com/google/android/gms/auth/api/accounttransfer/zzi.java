package com.google.android.gms.auth.api.accounttransfer;

import android.os.RemoteException;
import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;
import com.google.android.gms.internal.zzavd;
import com.google.android.gms.internal.zzavl;

/* loaded from: classes.dex */
final class zzi extends AccountTransferClient.zzc {
    private /* synthetic */ zzavl zzedu;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzi(AccountTransferClient accountTransferClient, zzavl zzavl) {
        super(null);
        this.zzedu = zzavl;
    }

    @Override // com.google.android.gms.auth.api.accounttransfer.AccountTransferClient.zzb
    protected final void zza(zzavd zzavd) throws RemoteException {
        zzavd.zza(this.zzedy, this.zzedu);
    }
}
