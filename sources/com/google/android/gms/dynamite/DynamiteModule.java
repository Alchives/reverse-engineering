package com.google.android.gms.dynamite;

import android.content.Context;
import android.database.Cursor;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.common.zzf;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.zzn;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;

/* loaded from: classes.dex */
public final class DynamiteModule {
    private static Boolean zzgwq;
    private static zzk zzgwr;
    private static zzm zzgws;
    private static String zzgwt;
    private static final ThreadLocal<zza> zzgwu = new ThreadLocal<>();
    private static final zzi zzgwv = new zza();
    public static final zzd zzgww = new zzb();
    private static zzd zzgwx = new zzc();
    public static final zzd zzgwy = new zzd();
    public static final zzd zzgwz = new zze();
    public static final zzd zzgxa = new zzf();
    public static final zzd zzgxb = new zzg();
    private final Context zzgxc;

    /* loaded from: classes.dex */
    public static class DynamiteLoaderClassLoader {
        public static ClassLoader sClassLoader;
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class zza {
        public Cursor zzgxd;

        private zza() {
        }

        /* synthetic */ zza(zza zza) {
            this();
        }
    }

    /* loaded from: classes.dex */
    static class zzb implements zzi {
        private final int zzgxe;
        private final int zzgxf = 0;

        public zzb(int i, int i2) {
            this.zzgxe = i;
        }

        @Override // com.google.android.gms.dynamite.zzi
        public final int zzab(Context context, String str) {
            return this.zzgxe;
        }

        @Override // com.google.android.gms.dynamite.zzi
        public final int zzc(Context context, String str, boolean z) {
            return 0;
        }
    }

    /* loaded from: classes.dex */
    public static class zzc extends Exception {
        private zzc(String str) {
            super(str);
        }

        /* synthetic */ zzc(String str, zza zza) {
            this(str);
        }

        private zzc(String str, Throwable th) {
            super(str, th);
        }

        /* synthetic */ zzc(String str, Throwable th, zza zza) {
            this(str, th);
        }
    }

    /* loaded from: classes.dex */
    public interface zzd {
        zzj zza(Context context, String str, zzi zzi) throws zzc;
    }

    private DynamiteModule(Context context) {
        this.zzgxc = (Context) zzbq.checkNotNull(context);
    }

    private static Context zza(Context context, String str, int i, Cursor cursor, zzm zzm) {
        try {
            return (Context) zzn.zzx(zzm.zza(zzn.zzz(context), str, i, zzn.zzz(cursor)));
        } catch (Exception e) {
            String valueOf = String.valueOf(e.toString());
            Log.e("DynamiteModule", valueOf.length() != 0 ? "Failed to load DynamiteLoader: ".concat(valueOf) : new String("Failed to load DynamiteLoader: "));
            return null;
        }
    }

    public static DynamiteModule zza(Context context, zzd zzd2, String str) throws zzc {
        ThreadLocal<zza> threadLocal = zzgwu;
        zza zza2 = threadLocal.get();
        zza zza3 = new zza(null);
        threadLocal.set(zza3);
        try {
            zzj zza4 = zzd2.zza(context, str, zzgwv);
            Log.i("DynamiteModule", new StringBuilder(String.valueOf(str).length() + 68 + String.valueOf(str).length()).append("Considering local module ").append(str).append(":").append(zza4.zzgxg).append(" and remote module ").append(str).append(":").append(zza4.zzgxh).toString());
            if (zza4.zzgxi == 0 || ((zza4.zzgxi == -1 && zza4.zzgxg == 0) || (zza4.zzgxi == 1 && zza4.zzgxh == 0))) {
                throw new zzc(new StringBuilder(91).append("No acceptable module found. Local version is ").append(zza4.zzgxg).append(" and remote version is ").append(zza4.zzgxh).append(".").toString(), (zza) null);
            } else if (zza4.zzgxi == -1) {
                DynamiteModule zzad = zzad(context, str);
                if (zza3.zzgxd != null) {
                    zza3.zzgxd.close();
                }
                threadLocal.set(zza2);
                return zzad;
            } else if (zza4.zzgxi == 1) {
                try {
                    DynamiteModule zza5 = zza(context, str, zza4.zzgxh);
                    if (zza3.zzgxd != null) {
                        zza3.zzgxd.close();
                    }
                    threadLocal.set(zza2);
                    return zza5;
                } catch (zzc e) {
                    String valueOf = String.valueOf(e.getMessage());
                    Log.w("DynamiteModule", valueOf.length() != 0 ? "Failed to load remote module: ".concat(valueOf) : new String("Failed to load remote module: "));
                    if (zza4.zzgxg == 0 || zzd2.zza(context, str, new zzb(zza4.zzgxg, 0)).zzgxi != -1) {
                        throw new zzc("Remote load failed. No local fallback found.", e, null);
                    }
                    DynamiteModule zzad2 = zzad(context, str);
                    if (zza3.zzgxd != null) {
                        zza3.zzgxd.close();
                    }
                    zzgwu.set(zza2);
                    return zzad2;
                }
            } else {
                throw new zzc(new StringBuilder(47).append("VersionPolicy returned invalid code:").append(zza4.zzgxi).toString(), (zza) null);
            }
        } catch (Throwable th) {
            if (zza3.zzgxd != null) {
                zza3.zzgxd.close();
            }
            zzgwu.set(zza2);
            throw th;
        }
    }

    private static DynamiteModule zza(Context context, String str, int i) throws zzc {
        Boolean bool;
        synchronized (DynamiteModule.class) {
            bool = zzgwq;
        }
        if (bool != null) {
            return bool.booleanValue() ? zzc(context, str, i) : zzb(context, str, i);
        }
        throw new zzc("Failed to determine which loading route to use.", (zza) null);
    }

    private static void zza(ClassLoader classLoader) throws zzc {
        zzm zzm;
        try {
            IBinder iBinder = (IBinder) classLoader.loadClass("com.google.android.gms.dynamiteloader.DynamiteLoaderV2").getConstructor(new Class[0]).newInstance(new Object[0]);
            if (iBinder == null) {
                zzm = null;
            } else {
                IInterface queryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.dynamite.IDynamiteLoaderV2");
                zzm = queryLocalInterface instanceof zzm ? (zzm) queryLocalInterface : new zzn(iBinder);
            }
            zzgws = zzm;
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException e) {
            throw new zzc("Failed to instantiate dynamite loader", e, null);
        }
    }

    public static int zzab(Context context, String str) {
        try {
            Class<?> loadClass = context.getApplicationContext().getClassLoader().loadClass(new StringBuilder("com.google.android.gms.dynamite.descriptors.".length() + 1 + String.valueOf(str).length() + "ModuleDescriptor".length()).append("com.google.android.gms.dynamite.descriptors.").append(str).append(".").append("ModuleDescriptor").toString());
            Field declaredField = loadClass.getDeclaredField("MODULE_ID");
            Field declaredField2 = loadClass.getDeclaredField("MODULE_VERSION");
            if (declaredField.get(null).equals(str)) {
                return declaredField2.getInt(null);
            }
            String valueOf = String.valueOf(declaredField.get(null));
            Log.e("DynamiteModule", new StringBuilder(String.valueOf(valueOf).length() + 51 + String.valueOf(str).length()).append("Module descriptor id '").append(valueOf).append("' didn't match expected id '").append(str).append("'").toString());
            return 0;
        } catch (ClassNotFoundException unused) {
            Log.w("DynamiteModule", new StringBuilder(String.valueOf(str).length() + 45).append("Local module descriptor class for ").append(str).append(" not found.").toString());
            return 0;
        } catch (Exception e) {
            String valueOf2 = String.valueOf(e.getMessage());
            Log.e("DynamiteModule", valueOf2.length() != 0 ? "Failed to load module descriptor class: ".concat(valueOf2) : new String("Failed to load module descriptor class: "));
            return 0;
        }
    }

    public static int zzac(Context context, String str) {
        return zzc(context, str, false);
    }

    private static DynamiteModule zzad(Context context, String str) {
        String valueOf = String.valueOf(str);
        Log.i("DynamiteModule", valueOf.length() != 0 ? "Selected local version of ".concat(valueOf) : new String("Selected local version of "));
        return new DynamiteModule(context.getApplicationContext());
    }

    private static DynamiteModule zzb(Context context, String str, int i) throws zzc {
        Log.i("DynamiteModule", new StringBuilder(String.valueOf(str).length() + 51).append("Selected remote version of ").append(str).append(", version >= ").append(i).toString());
        zzk zzdf = zzdf(context);
        if (zzdf != null) {
            try {
                IObjectWrapper zza2 = zzdf.zza(zzn.zzz(context), str, i);
                if (zzn.zzx(zza2) != null) {
                    return new DynamiteModule((Context) zzn.zzx(zza2));
                }
                throw new zzc("Failed to load remote module.", (zza) null);
            } catch (RemoteException e) {
                throw new zzc("Failed to load remote module.", e, null);
            }
        } else {
            throw new zzc("Failed to create IDynamiteLoader.", (zza) null);
        }
    }

    public static int zzc(Context context, String str, boolean z) {
        Class<?> loadClass;
        Field declaredField;
        synchronized (DynamiteModule.class) {
            Boolean bool = zzgwq;
            if (bool == null) {
                try {
                    loadClass = context.getApplicationContext().getClassLoader().loadClass(DynamiteLoaderClassLoader.class.getName());
                    declaredField = loadClass.getDeclaredField("sClassLoader");
                } catch (ClassNotFoundException | IllegalAccessException | NoSuchFieldException e) {
                    String valueOf = String.valueOf(e);
                    Log.w("DynamiteModule", new StringBuilder(String.valueOf(valueOf).length() + 30).append("Failed to load module via V2: ").append(valueOf).toString());
                    bool = Boolean.FALSE;
                }
                synchronized (loadClass) {
                    ClassLoader classLoader = (ClassLoader) declaredField.get(null);
                    if (classLoader != null) {
                        if (classLoader != ClassLoader.getSystemClassLoader()) {
                            try {
                                zza(classLoader);
                            } catch (zzc unused) {
                            }
                            bool = Boolean.TRUE;
                            zzgwq = bool;
                        }
                    } else if ("com.google.android.gms".equals(context.getApplicationContext().getPackageName())) {
                        declaredField.set(null, ClassLoader.getSystemClassLoader());
                    } else {
                        try {
                            int zze = zze(context, str, z);
                            String str2 = zzgwt;
                            if (str2 != null && !str2.isEmpty()) {
                                zzh zzh = new zzh(zzgwt, ClassLoader.getSystemClassLoader());
                                zza(zzh);
                                declaredField.set(null, zzh);
                                zzgwq = Boolean.TRUE;
                                return zze;
                            }
                            return zze;
                        } catch (zzc unused2) {
                            declaredField.set(null, ClassLoader.getSystemClassLoader());
                        }
                    }
                    bool = Boolean.FALSE;
                    zzgwq = bool;
                }
            }
            if (!bool.booleanValue()) {
                return zzd(context, str, z);
            }
            try {
                return zze(context, str, z);
            } catch (zzc e2) {
                String valueOf2 = String.valueOf(e2.getMessage());
                Log.w("DynamiteModule", valueOf2.length() != 0 ? "Failed to retrieve remote module version: ".concat(valueOf2) : new String("Failed to retrieve remote module version: "));
                return 0;
            }
        }
    }

    private static DynamiteModule zzc(Context context, String str, int i) throws zzc {
        zzm zzm;
        Log.i("DynamiteModule", new StringBuilder(String.valueOf(str).length() + 51).append("Selected remote version of ").append(str).append(", version >= ").append(i).toString());
        synchronized (DynamiteModule.class) {
            zzm = zzgws;
        }
        if (zzm != null) {
            zza zza2 = zzgwu.get();
            if (zza2 == null || zza2.zzgxd == null) {
                throw new zzc("No result cursor", (zza) null);
            }
            Context zza3 = zza(context.getApplicationContext(), str, i, zza2.zzgxd, zzm);
            if (zza3 != null) {
                return new DynamiteModule(zza3);
            }
            throw new zzc("Failed to get module context", (zza) null);
        }
        throw new zzc("DynamiteLoaderV2 was not cached.", (zza) null);
    }

    private static int zzd(Context context, String str, boolean z) {
        zzk zzdf = zzdf(context);
        if (zzdf == null) {
            return 0;
        }
        try {
            return zzdf.zza(zzn.zzz(context), str, z);
        } catch (RemoteException e) {
            String valueOf = String.valueOf(e.getMessage());
            Log.w("DynamiteModule", valueOf.length() != 0 ? "Failed to retrieve remote module version: ".concat(valueOf) : new String("Failed to retrieve remote module version: "));
            return 0;
        }
    }

    private static zzk zzdf(Context context) {
        zzk zzk;
        synchronized (DynamiteModule.class) {
            zzk zzk2 = zzgwr;
            if (zzk2 != null) {
                return zzk2;
            }
            if (zzf.zzafy().isGooglePlayServicesAvailable(context) != 0) {
                return null;
            }
            try {
                IBinder iBinder = (IBinder) context.createPackageContext("com.google.android.gms", 3).getClassLoader().loadClass("com.google.android.gms.chimera.container.DynamiteLoaderImpl").newInstance();
                if (iBinder == null) {
                    zzk = null;
                } else {
                    IInterface queryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.dynamite.IDynamiteLoader");
                    zzk = queryLocalInterface instanceof zzk ? (zzk) queryLocalInterface : new zzl(iBinder);
                }
                if (zzk != null) {
                    zzgwr = zzk;
                    return zzk;
                }
            } catch (Exception e) {
                String valueOf = String.valueOf(e.getMessage());
                Log.e("DynamiteModule", valueOf.length() != 0 ? "Failed to load IDynamiteLoader from GmsCore: ".concat(valueOf) : new String("Failed to load IDynamiteLoader from GmsCore: "));
            }
            return null;
        }
    }

    /* JADX WARNING: Removed duplicated region for block: B:28:0x007a  */
    /* JADX WARNING: Removed duplicated region for block: B:47:0x00ab  */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private static int zze(android.content.Context r8, java.lang.String r9, boolean r10) throws com.google.android.gms.dynamite.DynamiteModule.zzc {
        /*
            r0 = 0
            android.content.ContentResolver r1 = r8.getContentResolver()     // Catch: Exception -> 0x0098, all -> 0x0096
            if (r10 == 0) goto L_0x000a
            java.lang.String r8 = "api_force_staging"
            goto L_0x000c
        L_0x000a:
            java.lang.String r8 = "api"
        L_0x000c:
            java.lang.String r10 = "content://com.google.android.gms.chimera/"
            int r2 = r10.length()     // Catch: Exception -> 0x0098, all -> 0x0096
            int r2 = r2 + 1
            int r3 = r8.length()     // Catch: Exception -> 0x0098, all -> 0x0096
            int r2 = r2 + r3
            java.lang.String r3 = java.lang.String.valueOf(r9)     // Catch: Exception -> 0x0098, all -> 0x0096
            int r3 = r3.length()     // Catch: Exception -> 0x0098, all -> 0x0096
            int r2 = r2 + r3
            java.lang.StringBuilder r3 = new java.lang.StringBuilder     // Catch: Exception -> 0x0098, all -> 0x0096
            r3.<init>(r2)     // Catch: Exception -> 0x0098, all -> 0x0096
            java.lang.StringBuilder r10 = r3.append(r10)     // Catch: Exception -> 0x0098, all -> 0x0096
            java.lang.StringBuilder r8 = r10.append(r8)     // Catch: Exception -> 0x0098, all -> 0x0096
            java.lang.String r10 = "/"
            java.lang.StringBuilder r8 = r8.append(r10)     // Catch: Exception -> 0x0098, all -> 0x0096
            java.lang.StringBuilder r8 = r8.append(r9)     // Catch: Exception -> 0x0098, all -> 0x0096
            java.lang.String r8 = r8.toString()     // Catch: Exception -> 0x0098, all -> 0x0096
            android.net.Uri r2 = android.net.Uri.parse(r8)     // Catch: Exception -> 0x0098, all -> 0x0096
            r3 = 0
            r4 = 0
            r5 = 0
            r6 = 0
            android.database.Cursor r8 = r1.query(r2, r3, r4, r5, r6)     // Catch: Exception -> 0x0098, all -> 0x0096
            if (r8 == 0) goto L_0x007e
            boolean r9 = r8.moveToFirst()     // Catch: Exception -> 0x0091, all -> 0x008d
            if (r9 == 0) goto L_0x007e
            r9 = 0
            int r9 = r8.getInt(r9)     // Catch: Exception -> 0x0091, all -> 0x008d
            if (r9 <= 0) goto L_0x0077
            java.lang.Class<com.google.android.gms.dynamite.DynamiteModule> r10 = com.google.android.gms.dynamite.DynamiteModule.class
            monitor-enter(r10)     // Catch: Exception -> 0x0091, all -> 0x008d
            r1 = 2
            java.lang.String r1 = r8.getString(r1)     // Catch: all -> 0x0074
            com.google.android.gms.dynamite.DynamiteModule.zzgwt = r1     // Catch: all -> 0x0074
            monitor-exit(r10)     // Catch: all -> 0x0074
            java.lang.ThreadLocal<com.google.android.gms.dynamite.DynamiteModule$zza> r10 = com.google.android.gms.dynamite.DynamiteModule.zzgwu     // Catch: Exception -> 0x0091, all -> 0x008d
            java.lang.Object r10 = r10.get()     // Catch: Exception -> 0x0091, all -> 0x008d
            com.google.android.gms.dynamite.DynamiteModule$zza r10 = (com.google.android.gms.dynamite.DynamiteModule.zza) r10     // Catch: Exception -> 0x0091, all -> 0x008d
            if (r10 == 0) goto L_0x0077
            android.database.Cursor r1 = r10.zzgxd     // Catch: Exception -> 0x0091, all -> 0x008d
            if (r1 != 0) goto L_0x0077
            r10.zzgxd = r8     // Catch: Exception -> 0x0091, all -> 0x008d
            goto L_0x0078
        L_0x0074:
            r9 = move-exception
            monitor-exit(r10)     // Catch: all -> 0x0074
            throw r9     // Catch: Exception -> 0x0091, all -> 0x008d
        L_0x0077:
            r0 = r8
        L_0x0078:
            if (r0 == 0) goto L_0x007d
            r0.close()
        L_0x007d:
            return r9
        L_0x007e:
            java.lang.String r9 = "DynamiteModule"
            java.lang.String r10 = "Failed to retrieve remote module version."
            android.util.Log.w(r9, r10)     // Catch: Exception -> 0x0091, all -> 0x008d
            com.google.android.gms.dynamite.DynamiteModule$zzc r9 = new com.google.android.gms.dynamite.DynamiteModule$zzc     // Catch: Exception -> 0x0091, all -> 0x008d
            java.lang.String r10 = "Failed to connect to dynamite module ContentResolver."
            r9.<init>(r10, r0)     // Catch: Exception -> 0x0091, all -> 0x008d
            throw r9     // Catch: Exception -> 0x0091, all -> 0x008d
        L_0x008d:
            r9 = move-exception
            r0 = r8
            r8 = r9
            goto L_0x00a9
        L_0x0091:
            r9 = move-exception
            r7 = r9
            r9 = r8
            r8 = r7
            goto L_0x009a
        L_0x0096:
            r8 = move-exception
            goto L_0x00a9
        L_0x0098:
            r8 = move-exception
            r9 = r0
        L_0x009a:
            boolean r10 = r8 instanceof com.google.android.gms.dynamite.DynamiteModule.zzc     // Catch: all -> 0x00a7
            if (r10 == 0) goto L_0x009f
            throw r8     // Catch: all -> 0x00a7
        L_0x009f:
            com.google.android.gms.dynamite.DynamiteModule$zzc r10 = new com.google.android.gms.dynamite.DynamiteModule$zzc     // Catch: all -> 0x00a7
            java.lang.String r1 = "V2 version check failed"
            r10.<init>(r1, r8, r0)     // Catch: all -> 0x00a7
            throw r10     // Catch: all -> 0x00a7
        L_0x00a7:
            r8 = move-exception
            r0 = r9
        L_0x00a9:
            if (r0 == 0) goto L_0x00ae
            r0.close()
        L_0x00ae:
            throw r8
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.dynamite.DynamiteModule.zze(android.content.Context, java.lang.String, boolean):int");
    }

    public final Context zzaqb() {
        return this.zzgxc;
    }

    public final IBinder zzhb(String str) throws zzc {
        try {
            return (IBinder) this.zzgxc.getClassLoader().loadClass(str).newInstance();
        } catch (ClassNotFoundException | IllegalAccessException | InstantiationException e) {
            String valueOf = String.valueOf(str);
            throw new zzc(valueOf.length() != 0 ? "Failed to instantiate module class: ".concat(valueOf) : new String("Failed to instantiate module class: "), e, null);
        }
    }
}
