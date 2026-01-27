package com.google.android.gms.auth.api;

import android.os.Bundle;
import com.google.android.gms.auth.api.credentials.CredentialsApi;
import com.google.android.gms.auth.api.credentials.PasswordSpecification;
import com.google.android.gms.auth.api.proxy.ProxyApi;
import com.google.android.gms.auth.api.signin.GoogleSignInApi;
import com.google.android.gms.auth.api.signin.GoogleSignInOptions;
import com.google.android.gms.auth.api.signin.internal.zzc;
import com.google.android.gms.auth.api.signin.internal.zzd;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.internal.zzaur;
import com.google.android.gms.internal.zzaus;
import com.google.android.gms.internal.zzaut;
import com.google.android.gms.internal.zzavp;
import com.google.android.gms.internal.zzavy;
import com.google.android.gms.internal.zzawx;

/* loaded from: classes.dex */
public final class Auth {
    public static final Api<AuthCredentialsOptions> CREDENTIALS_API;
    public static final Api<GoogleSignInOptions> GOOGLE_SIGN_IN_API;
    public static final Api.zzf<zzavy> zzecv;
    public static final Api.zzf<zzd> zzecx;
    private static final Api.zza<zzavy, AuthCredentialsOptions> zzecy;
    private static final Api.zza<zzaut, Api.ApiOptions.NoOptions> zzecz;
    private static final Api.zza<zzd, GoogleSignInOptions> zzeda;
    private static Api<Api.ApiOptions.NoOptions> zzedb;
    private static Api.zzf<zzaut> zzecw = new Api.zzf<>();
    public static final Api<zzf> PROXY_API = zzd.API;
    public static final ProxyApi ProxyApi = new zzawx();
    public static final CredentialsApi CredentialsApi = new zzavp();
    private static zzaur zzedc = new zzaus();
    public static final GoogleSignInApi GoogleSignInApi = new zzc();

    @Deprecated
    /* loaded from: classes.dex */
    public static class AuthCredentialsOptions implements Api.ApiOptions.Optional {
        private static AuthCredentialsOptions zzedd = new Builder().zzaat();
        private final String zzede = null;
        private final PasswordSpecification zzedf;
        private final boolean zzedg;

        @Deprecated
        /* loaded from: classes.dex */
        public static class Builder {
            protected PasswordSpecification zzedf = PasswordSpecification.zzeft;
            protected Boolean zzedh = false;

            public Builder forceEnableSaveDialog() {
                this.zzedh = true;
                return this;
            }

            public AuthCredentialsOptions zzaat() {
                return new AuthCredentialsOptions(this);
            }
        }

        public AuthCredentialsOptions(Builder builder) {
            this.zzedf = builder.zzedf;
            this.zzedg = builder.zzedh.booleanValue();
        }

        public final Bundle toBundle() {
            Bundle bundle = new Bundle();
            bundle.putString("consumer_package", null);
            bundle.putParcelable("password_specification", this.zzedf);
            bundle.putBoolean("force_save_dialog", this.zzedg);
            return bundle;
        }

        public final PasswordSpecification zzaas() {
            return this.zzedf;
        }
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [com.google.android.gms.internal.zzaus, com.google.android.gms.internal.zzaur] */
    static {
        Api.zzf<zzavy> zzf = new Api.zzf<>();
        zzecv = zzf;
        Api.zzf<zzd> zzf2 = new Api.zzf<>();
        zzecx = zzf2;
        zza zza = new zza();
        zzecy = zza;
        zzb zzb = new zzb();
        zzecz = zzb;
        zzc zzc = new zzc();
        zzeda = zzc;
        CREDENTIALS_API = new Api<>("Auth.CREDENTIALS_API", zza, zzf);
        GOOGLE_SIGN_IN_API = new Api<>("Auth.GOOGLE_SIGN_IN_API", zzc, zzf2);
        zzedb = new Api<>("Auth.ACCOUNT_STATUS_API", zzb, zzecw);
    }

    private Auth() {
    }
}
