package com.google.android.gms.auth.api.accounttransfer;

import android.app.Activity;
import android.content.Context;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.internal.zzaux;
import com.google.android.gms.internal.zzauy;

/* loaded from: classes.dex */
public final class AccountTransfer {
    public static final String ACTION_ACCOUNT_EXPORT_DATA_AVAILABLE = "com.google.android.gms.auth.ACCOUNT_EXPORT_DATA_AVAILABLE";
    public static final String ACTION_ACCOUNT_IMPORT_DATA_AVAILABLE = "com.google.android.gms.auth.ACCOUNT_IMPORT_DATA_AVAILABLE";
    public static final String ACTION_START_ACCOUNT_EXPORT = "com.google.android.gms.auth.START_ACCOUNT_EXPORT";
    private static final Api.zzf<zzauy> zzedk;
    private static final Api.zza<zzauy, zzo> zzedl;
    private static Api<zzo> zzedm;
    @Deprecated
    private static zzb zzedn = new zzaux();
    private static zzr zzedo = new zzaux();

    /* JADX WARN: Type inference failed for: r0v1, types: [com.google.android.gms.internal.zzaux, com.google.android.gms.auth.api.accounttransfer.zzb] */
    /* JADX WARN: Type inference failed for: r0v2, types: [com.google.android.gms.internal.zzaux, com.google.android.gms.auth.api.accounttransfer.zzr] */
    static {
        Api.zzf<zzauy> zzf = new Api.zzf<>();
        zzedk = zzf;
        zza zza = new zza();
        zzedl = zza;
        zzedm = new Api<>("AccountTransfer.ACCOUNT_TRANSFER_API", zza, zzf);
    }

    private AccountTransfer() {
    }

    public static AccountTransferClient getAccountTransferClient(Activity activity) {
        return new AccountTransferClient(activity);
    }

    public static AccountTransferClient getAccountTransferClient(Context context) {
        return new AccountTransferClient(context);
    }
}
