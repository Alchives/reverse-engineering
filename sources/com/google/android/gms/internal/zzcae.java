package com.google.android.gms.internal;

import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.zzde;
import com.google.android.gms.common.api.internal.zzn;
import com.google.android.gms.tasks.TaskCompletionSource;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzcae implements zzn<Status> {
    private /* synthetic */ TaskCompletionSource zzhft;

    /* access modifiers changed from: package-private */
    public zzcae(TaskCompletionSource taskCompletionSource) {
        this.zzhft = taskCompletionSource;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.common.api.internal.zzn
    public final /* synthetic */ void setResult(Status status) {
        Status status2 = status;
        zzde.zza(status2, Boolean.valueOf(status2.isSuccess()), this.zzhft);
    }

    @Override // com.google.android.gms.common.api.internal.zzn
    public final void zzu(Status status) {
        throw new UnsupportedOperationException("This method should never get invoked");
    }
}
