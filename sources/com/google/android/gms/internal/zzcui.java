package com.google.android.gms.internal;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Binder;
import android.os.Build;
import android.os.UserManager;
import androidx.core.content.PermissionChecker;

/* loaded from: classes.dex */
public abstract class zzcui<T> {
    private static Context zzair = null;
    private static boolean zzcek = false;
    private static final Object zzjwy = new Object();
    private static Boolean zzjwz;
    private final zzcup zzjxa;
    final String zzjxb;
    private final String zzjxc;
    private final T zzjxd;
    private T zzjxe;

    private zzcui(zzcup zzcup, String str, T t) {
        this.zzjxe = null;
        if (zzcup.zza(zzcup) == null && zzcup.zzb(zzcup) == null) {
            throw new IllegalArgumentException("Must pass a valid SharedPreferences file name or ContentProvider URI");
        } else if (zzcup.zza(zzcup) == null || zzcup.zzb(zzcup) == null) {
            this.zzjxa = zzcup;
            String valueOf = String.valueOf(zzcup.zzc(zzcup));
            String valueOf2 = String.valueOf(str);
            this.zzjxc = valueOf2.length() != 0 ? valueOf.concat(valueOf2) : new String(valueOf);
            String valueOf3 = String.valueOf(zzcup.zzd(zzcup));
            String valueOf4 = String.valueOf(str);
            this.zzjxb = valueOf4.length() != 0 ? valueOf3.concat(valueOf4) : new String(valueOf3);
            this.zzjxd = t;
        } else {
            throw new IllegalArgumentException("Must pass one of SharedPreferences file name or ContentProvider URI");
        }
    }

    /* access modifiers changed from: package-private */
    public /* synthetic */ zzcui(zzcup zzcup, String str, Object obj, zzcum zzcum) {
        this(zzcup, str, obj);
    }

    /* access modifiers changed from: private */
    public static zzcui<String> zza(zzcup zzcup, String str, String str2) {
        return new zzcun(zzcup, str, str2);
    }

    private static <V> V zza(zzcuo<V> zzcuo) {
        try {
            return zzcuo.zzbct();
        } catch (SecurityException unused) {
            long clearCallingIdentity = Binder.clearCallingIdentity();
            try {
                return zzcuo.zzbct();
            } finally {
                Binder.restoreCallingIdentity(clearCallingIdentity);
            }
        }
    }

    private final T zzbcp() {
        if (!zzg("gms:phenotype:phenotype_flag:debug_bypass_phenotype", false)) {
            if (zzcup.zzb(this.zzjxa) != null) {
                String str = (String) zza(new zzcuo(this, zzctv.zza(zzair.getContentResolver(), zzcup.zzb(this.zzjxa))) { // from class: com.google.android.gms.internal.zzcuj
                    private final zzcui zzjxf;
                    private final zzctv zzjxg;

                    /* access modifiers changed from: package-private */
                    {
                        this.zzjxf = r1;
                        this.zzjxg = r2;
                    }

                    @Override // com.google.android.gms.internal.zzcuo
                    public final Object zzbct() {
                        return this.zzjxg.zzbcm().get(this.zzjxf.zzjxb);
                    }
                });
                if (str != null) {
                    return zzkt(str);
                }
            } else if (zzcup.zza(this.zzjxa) == null || (Build.VERSION.SDK_INT >= 24 && !zzair.isDeviceProtectedStorage() && !((UserManager) zzair.getSystemService(UserManager.class)).isUserUnlocked())) {
                return null;
            } else {
                SharedPreferences sharedPreferences = zzair.getSharedPreferences(zzcup.zza(this.zzjxa), 0);
                if (sharedPreferences.contains(this.zzjxb)) {
                    return zzb(sharedPreferences);
                }
            }
        }
        return null;
    }

    private final T zzbcq() {
        String str;
        if (zzcup.zzf(this.zzjxa) || !zzbcr() || (str = (String) zza(new zzcuo(this) { // from class: com.google.android.gms.internal.zzcuk
            private final zzcui zzjxf;

            /* access modifiers changed from: package-private */
            {
                this.zzjxf = r1;
            }

            @Override // com.google.android.gms.internal.zzcuo
            public final Object zzbct() {
                return this.zzjxf.zzbcs();
            }
        })) == null) {
            return null;
        }
        return zzkt(str);
    }

    private static boolean zzbcr() {
        if (zzjwz == null) {
            Context context = zzair;
            boolean z = false;
            if (context == null) {
                return false;
            }
            if (PermissionChecker.checkCallingOrSelfPermission(context, "com.google.android.providers.gsf.permission.READ_GSERVICES") == 0) {
                z = true;
            }
            zzjwz = Boolean.valueOf(z);
        }
        return zzjwz.booleanValue();
    }

    public static void zzdz(Context context) {
        Context applicationContext;
        if (zzair == null) {
            synchronized (zzjwy) {
                if ((Build.VERSION.SDK_INT < 24 || !context.isDeviceProtectedStorage()) && (applicationContext = context.getApplicationContext()) != null) {
                    context = applicationContext;
                }
                if (zzair != context) {
                    zzjwz = null;
                }
                zzair = context;
            }
            zzcek = false;
        }
    }

    /* access modifiers changed from: package-private */
    public static boolean zzg(String str, boolean z) {
        if (zzbcr()) {
            return ((Boolean) zza(new zzcuo(str, false) { // from class: com.google.android.gms.internal.zzcul
                private final String zzdec;
                private final boolean zzjxh = false;

                /* access modifiers changed from: package-private */
                {
                    this.zzdec = r1;
                }

                @Override // com.google.android.gms.internal.zzcuo
                public final Object zzbct() {
                    return Boolean.valueOf(zzdmf.zza(zzcui.zzair.getContentResolver(), this.zzdec, this.zzjxh));
                }
            })).booleanValue();
        }
        return false;
    }

    public final T get() {
        if (zzair != null) {
            if (zzcup.zze(this.zzjxa)) {
                T zzbcq = zzbcq();
                if (zzbcq != null) {
                    return zzbcq;
                }
                T zzbcp = zzbcp();
                if (zzbcp != null) {
                    return zzbcp;
                }
            } else {
                T zzbcp2 = zzbcp();
                if (zzbcp2 != null) {
                    return zzbcp2;
                }
                T zzbcq2 = zzbcq();
                if (zzbcq2 != null) {
                    return zzbcq2;
                }
            }
            return this.zzjxd;
        }
        throw new IllegalStateException("Must call PhenotypeFlag.init() first");
    }

    public abstract T zzb(SharedPreferences sharedPreferences);

    /* access modifiers changed from: package-private */
    public final /* synthetic */ String zzbcs() {
        return zzdmf.zza(zzair.getContentResolver(), this.zzjxc, (String) null);
    }

    public abstract T zzkt(String str);
}
