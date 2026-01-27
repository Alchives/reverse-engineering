package com.google.android.gms.auth.api.credentials;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import com.google.android.gms.auth.api.Auth;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.internal.zzcz;
import com.google.android.gms.common.api.internal.zzg;
import com.google.android.gms.common.internal.zzbj;
import com.google.android.gms.internal.zzavx;
import com.google.android.gms.tasks.Task;

/* loaded from: classes.dex */
public class CredentialsClient extends GoogleApi<Auth.AuthCredentialsOptions> {
    /* access modifiers changed from: package-private */
    public CredentialsClient(Activity activity, Auth.AuthCredentialsOptions authCredentialsOptions) {
        super(activity, Auth.CREDENTIALS_API, authCredentialsOptions, (zzcz) new zzg());
    }

    /* access modifiers changed from: package-private */
    public CredentialsClient(Context context, Auth.AuthCredentialsOptions authCredentialsOptions) {
        super(context, Auth.CREDENTIALS_API, authCredentialsOptions, new zzg());
    }

    public Task<Void> delete(Credential credential) {
        return zzbj.zzb(Auth.CredentialsApi.delete(zzago(), credential));
    }

    public Task<Void> disableAutoSignIn() {
        return zzbj.zzb(Auth.CredentialsApi.disableAutoSignIn(zzago()));
    }

    public PendingIntent getHintPickerIntent(HintRequest hintRequest) {
        return zzavx.zza(getApplicationContext(), zzagm(), hintRequest);
    }

    public Task<CredentialRequestResponse> request(CredentialRequest credentialRequest) {
        return zzbj.zza(Auth.CredentialsApi.request(zzago(), credentialRequest), new CredentialRequestResponse());
    }

    public Task<Void> save(Credential credential) {
        return zzbj.zzb(Auth.CredentialsApi.save(zzago(), credential));
    }
}
