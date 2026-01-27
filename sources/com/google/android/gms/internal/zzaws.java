package com.google.android.gms.internal;

import android.app.Activity;
import android.content.Context;
import com.google.android.gms.auth.api.phone.SmsRetrieverClient;
import com.google.android.gms.tasks.Task;

/* loaded from: classes.dex */
public final class zzaws extends SmsRetrieverClient {
    public zzaws(Activity activity) {
        super(activity);
    }

    public zzaws(Context context) {
        super(context);
    }

    /* JADX DEBUG: Type inference failed for r0v1. Raw type applied. Possible types: com.google.android.gms.tasks.Task<TResult>, com.google.android.gms.tasks.Task<java.lang.Void> */
    @Override // com.google.android.gms.auth.api.phone.SmsRetrieverClient, com.google.android.gms.auth.api.phone.SmsRetrieverApi
    public final Task<Void> startSmsRetriever() {
        return zzb(new zzawt(this));
    }
}
