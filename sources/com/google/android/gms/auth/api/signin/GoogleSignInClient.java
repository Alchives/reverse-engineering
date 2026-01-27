package com.google.android.gms.auth.api.signin;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import com.google.android.gms.auth.api.Auth;
import com.google.android.gms.auth.api.signin.internal.zze;
import com.google.android.gms.common.GoogleApiAvailability;
import com.google.android.gms.common.api.GoogleApi;
import com.google.android.gms.common.api.internal.zzcz;
import com.google.android.gms.common.api.internal.zzg;
import com.google.android.gms.common.internal.zzbj;
import com.google.android.gms.common.internal.zzbo;
import com.google.android.gms.common.zzf;
import com.google.android.gms.dynamite.DynamiteModule;
import com.google.android.gms.tasks.Task;

/* loaded from: classes.dex */
public class GoogleSignInClient extends GoogleApi<GoogleSignInOptions> {
    private static final zza zzeha = new zza(null);
    private static int zzehb = zzb.zzehd;

    /* loaded from: classes.dex */
    static class zza implements zzbo<GoogleSignInResult, GoogleSignInAccount> {
        private zza() {
        }

        /* synthetic */ zza(zzc zzc) {
            this();
        }

        /* Return type fixed from 'java.lang.Object' to match base method */
        /* JADX DEBUG: Method arguments types fixed to match base method, original types: [com.google.android.gms.common.api.Result] */
        @Override // com.google.android.gms.common.internal.zzbo
        public final /* synthetic */ GoogleSignInAccount zzb(GoogleSignInResult googleSignInResult) {
            return googleSignInResult.getSignInAccount();
        }
    }

    /* JADX INFO: Failed to restore enum class, 'enum' modifier removed */
    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static final class zzb {
        public static final int zzehd = 1;
        public static final int zzehe = 2;
        public static final int zzehf = 3;
        public static final int zzehg = 4;
        private static final /* synthetic */ int[] zzehh = {1, 2, 3, 4};

        public static int[] values$50KLMJ33DTMIUPRFDTJMOP9FC5N68SJFD5I2UPRDECNM2TBKD0NM2S395TPMIPRED5N2UHRFDTJMOPAJD5JMSIBE8DM6IPBEEGI4IRBGDHIMQPBEEHGN8QBFDOTG____0() {
            return (int[]) zzehh.clone();
        }
    }

    /* access modifiers changed from: package-private */
    public GoogleSignInClient(Activity activity, GoogleSignInOptions googleSignInOptions) {
        super(activity, Auth.GOOGLE_SIGN_IN_API, googleSignInOptions, (zzcz) new zzg());
    }

    /* access modifiers changed from: package-private */
    public GoogleSignInClient(Context context, GoogleSignInOptions googleSignInOptions) {
        super(context, Auth.GOOGLE_SIGN_IN_API, googleSignInOptions, new zzg());
    }

    private final synchronized int zzabd() {
        if (zzehb == zzb.zzehd) {
            Context applicationContext = getApplicationContext();
            int isGooglePlayServicesAvailable = GoogleApiAvailability.getInstance().isGooglePlayServicesAvailable(applicationContext);
            zzehb = isGooglePlayServicesAvailable == 0 ? zzb.zzehg : (zzf.zza(applicationContext, isGooglePlayServicesAvailable, null) != null || DynamiteModule.zzab(applicationContext, "com.google.android.gms.auth.api.fallback") == 0) ? zzb.zzehe : zzb.zzehf;
        }
        return zzehb;
    }

    public Intent getSignInIntent() {
        Context applicationContext = getApplicationContext();
        int i = zzc.zzehc[zzabd() - 1];
        return i != 1 ? i != 2 ? zze.zzc(applicationContext, zzagm()) : zze.zza(applicationContext, zzagm()) : zze.zzb(applicationContext, zzagm());
    }

    public Task<Void> revokeAccess() {
        return zzbj.zzb(zze.zzb(zzago(), getApplicationContext(), zzabd() == zzb.zzehf));
    }

    public Task<Void> signOut() {
        return zzbj.zzb(zze.zza(zzago(), getApplicationContext(), zzabd() == zzb.zzehf));
    }

    public Task<GoogleSignInAccount> silentSignIn() {
        return zzbj.zza(zze.zza(zzago(), getApplicationContext(), zzagm(), zzabd() == zzb.zzehf), zzeha);
    }
}
