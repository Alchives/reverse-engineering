package com.google.android.gms.internal;

import android.os.SystemClock;
import java.io.IOException;
import java.io.InputStream;
import java.net.MalformedURLException;
import java.net.SocketTimeoutException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/* loaded from: classes.dex */
public class zzai implements zzm {
    private static boolean DEBUG = zzae.DEBUG;
    @Deprecated
    private zzaq zzbp;
    private final zzah zzbq;
    private zzaj zzbr;

    public zzai(zzah zzah) {
        this(zzah, new zzaj(4096));
    }

    private zzai(zzah zzah, zzaj zzaj) {
        this.zzbq = zzah;
        this.zzbp = zzah;
        this.zzbr = zzaj;
    }

    @Deprecated
    public zzai(zzaq zzaq) {
        this(zzaq, new zzaj(4096));
    }

    @Deprecated
    private zzai(zzaq zzaq, zzaj zzaj) {
        this.zzbp = zzaq;
        this.zzbq = new zzag(zzaq);
        this.zzbr = zzaj;
    }

    private static List<zzl> zza(List<zzl> list, zzc zzc) {
        TreeSet treeSet = new TreeSet(String.CASE_INSENSITIVE_ORDER);
        if (!list.isEmpty()) {
            for (zzl zzl : list) {
                treeSet.add(zzl.getName());
            }
        }
        ArrayList arrayList = new ArrayList(list);
        if (zzc.zzg != null) {
            if (!zzc.zzg.isEmpty()) {
                for (zzl zzl2 : zzc.zzg) {
                    if (!treeSet.contains(zzl2.getName())) {
                        arrayList.add(zzl2);
                    }
                }
            }
        } else if (!zzc.zzf.isEmpty()) {
            for (Map.Entry<String, String> entry : zzc.zzf.entrySet()) {
                if (!treeSet.contains(entry.getKey())) {
                    arrayList.add(new zzl(entry.getKey(), entry.getValue()));
                }
            }
        }
        return arrayList;
    }

    private static void zza(String str, zzr<?> zzr, zzad zzad) throws zzad {
        zzaa zzi = zzr.zzi();
        int zzh = zzr.zzh();
        try {
            zzi.zza(zzad);
            zzr.zzb(String.format("%s-retry [timeout=%s]", str, Integer.valueOf(zzh)));
        } catch (zzad e) {
            zzr.zzb(String.format("%s-timeout-giveup [timeout=%s]", str, Integer.valueOf(zzh)));
            throw e;
        }
    }

    private final byte[] zza(InputStream inputStream, int i) throws IOException, zzab {
        zzat zzat = new zzat(this.zzbr, i);
        try {
            if (inputStream != null) {
                byte[] zzb = this.zzbr.zzb(1024);
                while (true) {
                    int read = inputStream.read(zzb);
                    if (read == -1) {
                        break;
                    }
                    zzat.write(zzb, 0, read);
                }
                byte[] byteArray = zzat.toByteArray();
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (IOException unused) {
                        zzae.zza("Error occurred when closing InputStream", new Object[0]);
                    }
                }
                this.zzbr.zza(zzb);
                zzat.close();
                return byteArray;
            }
            throw new zzab();
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (IOException unused2) {
                    zzae.zza("Error occurred when closing InputStream", new Object[0]);
                }
            }
            this.zzbr.zza(null);
            zzat.close();
            throw th;
        }
    }

    @Override // com.google.android.gms.internal.zzm
    public zzp zzc(zzr<?> zzr) throws zzad {
        String str;
        zzad zzad;
        List list;
        byte[] bArr;
        IOException e;
        Map<String, String> map;
        long elapsedRealtime = SystemClock.elapsedRealtime();
        while (true) {
            List emptyList = Collections.emptyList();
            zzap zzap = null;
            try {
                try {
                    zzc zze = zzr.zze();
                    if (zze == null) {
                        map = Collections.emptyMap();
                    } else {
                        HashMap hashMap = new HashMap();
                        if (zze.zza != null) {
                            hashMap.put("If-None-Match", zze.zza);
                        }
                        if (zze.zzc > 0) {
                            hashMap.put("If-Modified-Since", zzao.zzb(zze.zzc));
                        }
                        map = hashMap;
                    }
                    zzap zza = this.zzbq.zza(zzr, map);
                    try {
                        int statusCode = zza.getStatusCode();
                        List<zzl> zzp = zza.zzp();
                        if (statusCode == 304) {
                            zzc zze2 = zzr.zze();
                            return zze2 == null ? new zzp(304, (byte[]) null, true, SystemClock.elapsedRealtime() - elapsedRealtime, zzp) : new zzp(304, zze2.data, true, SystemClock.elapsedRealtime() - elapsedRealtime, zza(zzp, zze2));
                        }
                        InputStream content = zza.getContent();
                        byte[] zza2 = content != null ? zza(content, zza.getContentLength()) : new byte[0];
                        long elapsedRealtime2 = SystemClock.elapsedRealtime() - elapsedRealtime;
                        if (DEBUG || elapsedRealtime2 > 3000) {
                            Object[] objArr = new Object[5];
                            objArr[0] = zzr;
                            objArr[1] = Long.valueOf(elapsedRealtime2);
                            objArr[2] = zza2 != null ? Integer.valueOf(zza2.length) : "null";
                            objArr[3] = Integer.valueOf(statusCode);
                            objArr[4] = Integer.valueOf(zzr.zzi().zzc());
                            zzae.zzb("HTTP response for request=<%s> [lifetime=%d], [size=%s], [rc=%d], [retryCount=%s]", objArr);
                        }
                        if (statusCode >= 200 && statusCode <= 299) {
                            return new zzp(statusCode, zza2, false, SystemClock.elapsedRealtime() - elapsedRealtime, zzp);
                        }
                        throw new IOException();
                    } catch (IOException e2) {
                        e = e2;
                        list = emptyList;
                        bArr = null;
                        zzap = zza;
                        if (zzap != null) {
                            int statusCode2 = zzap.getStatusCode();
                            zzae.zzc("Unexpected response code %d for %s", Integer.valueOf(statusCode2), zzr.getUrl());
                            if (bArr != null) {
                                zzp zzp2 = new zzp(statusCode2, bArr, false, SystemClock.elapsedRealtime() - elapsedRealtime, (List<zzl>) list);
                                if (statusCode2 == 401 || statusCode2 == 403) {
                                    zzad = new zza(zzp2);
                                    str = "auth";
                                } else if (statusCode2 >= 400 && statusCode2 <= 499) {
                                    throw new zzg(zzp2);
                                } else if (statusCode2 < 500 || statusCode2 > 599) {
                                    throw new zzab(zzp2);
                                } else {
                                    throw new zzab(zzp2);
                                }
                            } else {
                                zzad = new zzo();
                                str = "network";
                            }
                            zza(str, zzr, zzad);
                        } else {
                            throw new zzq(e);
                        }
                    }
                } catch (IOException e3) {
                    e = e3;
                    list = emptyList;
                    bArr = null;
                }
            } catch (MalformedURLException e4) {
                String valueOf = String.valueOf(zzr.getUrl());
                throw new RuntimeException(valueOf.length() != 0 ? "Bad URL ".concat(valueOf) : new String("Bad URL "), e4);
            } catch (SocketTimeoutException unused) {
                zzad = new zzac();
                str = "socket";
            }
            zza(str, zzr, zzad);
        }
    }
}
