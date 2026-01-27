package com.google.android.gms.auth.account;

import android.accounts.Account;
import com.google.android.gms.auth.account.WorkAccountApi;
import com.google.android.gms.common.internal.zzbo;

/* loaded from: classes.dex */
final class zzg implements zzbo<WorkAccountApi.AddAccountResult, Account> {
    /* access modifiers changed from: package-private */
    public zzg(WorkAccountClient workAccountClient) {
    }

    /* Return type fixed from 'java.lang.Object' to match base method */
    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Result] */
    @Override // com.google.android.gms.common.internal.zzbo
    public final /* synthetic */ Account zzb(WorkAccountApi.AddAccountResult addAccountResult) {
        return addAccountResult.getAccount();
    }
}
