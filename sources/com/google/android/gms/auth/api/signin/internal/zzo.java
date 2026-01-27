package com.google.android.gms.auth.api.signin.internal;

import android.content.Context;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.auth.api.signin.GoogleSignInOptions;
import com.google.android.gms.common.internal.zzbq;

/* loaded from: classes.dex */
public final class zzo {
    private static zzo zzeif;
    private zzz zzeig;
    private GoogleSignInAccount zzeih;
    private GoogleSignInOptions zzeii;

    private zzo(Context context) {
        zzz zzbt = zzz.zzbt(context);
        this.zzeig = zzbt;
        this.zzeih = zzbt.zzabt();
        this.zzeii = this.zzeig.zzabu();
    }

    public static synchronized zzo zzbr(Context context) {
        zzo zzbs;
        synchronized (zzo.class) {
            zzbs = zzbs(context.getApplicationContext());
        }
        return zzbs;
    }

    private static synchronized zzo zzbs(Context context) {
        zzo zzo;
        synchronized (zzo.class) {
            if (zzeif == null) {
                zzeif = new zzo(context);
            }
            zzo = zzeif;
        }
        return zzo;
    }

    public final synchronized void clear() {
        this.zzeig.clear();
        this.zzeih = null;
        this.zzeii = null;
    }

    public final synchronized void zza(GoogleSignInOptions googleSignInOptions, GoogleSignInAccount googleSignInAccount) {
        zzz zzz = this.zzeig;
        zzbq.checkNotNull(googleSignInAccount);
        zzbq.checkNotNull(googleSignInOptions);
        zzz.zzo("defaultGoogleSignInAccount", googleSignInAccount.zzaba());
        zzz.zza(googleSignInAccount, googleSignInOptions);
        this.zzeih = googleSignInAccount;
        this.zzeii = googleSignInOptions;
    }

    public final synchronized GoogleSignInAccount zzabl() {
        return this.zzeih;
    }

    public final synchronized GoogleSignInOptions zzabm() {
        return this.zzeii;
    }
}
