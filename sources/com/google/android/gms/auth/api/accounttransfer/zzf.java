package com.google.android.gms.auth.api.accounttransfer;

import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;

/* loaded from: classes.dex */
final class zzf extends AccountTransferClient.zza<byte[]> {
    private /* synthetic */ zze zzedr;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzf(zze zze, AccountTransferClient.zzb zzb) {
        super(zzb);
        this.zzedr = zze;
    }

    @Override // com.google.android.gms.internal.zzauw, com.google.android.gms.internal.zzavb
    public final void zzh(byte[] bArr) {
        this.zzedr.setResult(bArr);
    }
}
