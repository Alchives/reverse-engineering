package com.google.android.gms.auth.api.accounttransfer;

import com.google.android.gms.auth.api.accounttransfer.AccountTransferClient;

/* loaded from: classes.dex */
final class zzh extends AccountTransferClient.zza<DeviceMetaData> {
    private /* synthetic */ zzg zzedt;

    /* access modifiers changed from: package-private */
    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzh(zzg zzg, AccountTransferClient.zzb zzb) {
        super(zzb);
        this.zzedt = zzg;
    }

    @Override // com.google.android.gms.internal.zzauw, com.google.android.gms.internal.zzavb
    public final void zza(DeviceMetaData deviceMetaData) {
        this.zzedt.setResult(deviceMetaData);
    }
}
