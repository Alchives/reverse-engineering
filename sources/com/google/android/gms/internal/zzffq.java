package com.google.android.gms.internal;

import com.google.android.gms.internal.zzffs;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
final class zzffq<FieldDescriptorType extends zzffs<FieldDescriptorType>> {
    private static final zzffq zzpgm = new zzffq(true);
    private boolean zzktj;
    private final zzfhy<FieldDescriptorType, Object> zzpgk;
    private boolean zzpgl;

    private zzffq() {
        this.zzpgl = false;
        this.zzpgk = zzfhy.zzma(16);
    }

    private zzffq(boolean z) {
        this.zzpgl = false;
        zzfhy<FieldDescriptorType, Object> zzma = zzfhy.zzma(0);
        this.zzpgk = zzma;
        if (!this.zzktj) {
            zzma.zzbiy();
            this.zzktj = true;
        }
    }

    /* access modifiers changed from: package-private */
    public static int zza(zzfiy zzfiy, int i, Object obj) {
        int zzlg = zzffg.zzlg(i);
        if (zzfiy == zzfiy.GROUP) {
            zzffz.zzh((zzfhe) obj);
            zzlg <<= 1;
        }
        return zzlg + zzb(zzfiy, obj);
    }

    public static Object zza(zzffb zzffb, zzfiy zzfiy, boolean z) throws IOException {
        zzfje zzfje = zzfje.STRICT;
        switch (zzfix.zzpgo[zzfiy.ordinal()]) {
            case 1:
                return Double.valueOf(zzffb.readDouble());
            case 2:
                return Float.valueOf(zzffb.readFloat());
            case 3:
                return Long.valueOf(zzffb.zzcvv());
            case 4:
                return Long.valueOf(zzffb.zzcvu());
            case 5:
                return Integer.valueOf(zzffb.zzcvw());
            case 6:
                return Long.valueOf(zzffb.zzcvx());
            case 7:
                return Integer.valueOf(zzffb.zzcvy());
            case 8:
                return Boolean.valueOf(zzffb.zzcvz());
            case 9:
                return zzffb.zzcwb();
            case 10:
                return Integer.valueOf(zzffb.zzcwc());
            case 11:
                return Integer.valueOf(zzffb.zzcwe());
            case 12:
                return Long.valueOf(zzffb.zzcwf());
            case 13:
                return Integer.valueOf(zzffb.zzcwg());
            case 14:
                return Long.valueOf(zzffb.zzcwh());
            case 15:
                return zzfje.zza(zzffb);
            case 16:
                throw new IllegalArgumentException("readPrimitiveField() cannot handle nested groups.");
            case 17:
                throw new IllegalArgumentException("readPrimitiveField() cannot handle embedded messages.");
            case 18:
                throw new IllegalArgumentException("readPrimitiveField() cannot handle enums.");
            default:
                throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
        }
    }

    /* access modifiers changed from: package-private */
    public static void zza(zzffg zzffg, zzfiy zzfiy, int i, Object obj) throws IOException {
        if (zzfiy == zzfiy.GROUP) {
            zzfhe zzfhe = (zzfhe) obj;
            zzffz.zzh(zzfhe);
            zzffg.zze(i, zzfhe);
            return;
        }
        zzffg.zzz(i, zzfiy.zzdae());
        switch (zzffr.zzpgo[zzfiy.ordinal()]) {
            case 1:
                zzffg.zzn(((Double) obj).doubleValue());
                return;
            case 2:
                zzffg.zzf(((Float) obj).floatValue());
                return;
            case 3:
                zzffg.zzct(((Long) obj).longValue());
                return;
            case 4:
                zzffg.zzct(((Long) obj).longValue());
                return;
            case 5:
                zzffg.zzlc(((Integer) obj).intValue());
                return;
            case 6:
                zzffg.zzcv(((Long) obj).longValue());
                return;
            case 7:
                zzffg.zzlf(((Integer) obj).intValue());
                return;
            case 8:
                zzffg.zzdd(((Boolean) obj).booleanValue());
                return;
            case 9:
                ((zzfhe) obj).zza(zzffg);
                return;
            case 10:
                zzffg.zze((zzfhe) obj);
                return;
            case 11:
                if (obj instanceof zzfes) {
                    zzffg.zzay((zzfes) obj);
                    return;
                } else {
                    zzffg.zzts((String) obj);
                    return;
                }
            case 12:
                if (obj instanceof zzfes) {
                    zzffg.zzay((zzfes) obj);
                    return;
                }
                byte[] bArr = (byte[]) obj;
                zzffg.zzi(bArr, 0, bArr.length);
                return;
            case 13:
                zzffg.zzld(((Integer) obj).intValue());
                return;
            case 14:
                zzffg.zzlf(((Integer) obj).intValue());
                return;
            case 15:
                zzffg.zzcv(((Long) obj).longValue());
                return;
            case 16:
                zzffg.zzle(((Integer) obj).intValue());
                return;
            case 17:
                zzffg.zzcu(((Long) obj).longValue());
                return;
            case 18:
                if (obj instanceof zzfga) {
                    zzffg.zzlc(((zzfga) obj).zzhq());
                    return;
                } else {
                    zzffg.zzlc(((Integer) obj).intValue());
                    return;
                }
            default:
                return;
        }
    }

    private void zza(FieldDescriptorType fielddescriptortype, Object obj) {
        if (!fielddescriptortype.zzcxj()) {
            zza(fielddescriptortype.zzcxh(), obj);
        } else if (obj instanceof List) {
            ArrayList arrayList = new ArrayList();
            arrayList.addAll((List) obj);
            ArrayList arrayList2 = arrayList;
            int size = arrayList2.size();
            int i = 0;
            while (i < size) {
                Object obj2 = arrayList2.get(i);
                i++;
                zza(fielddescriptortype.zzcxh(), obj2);
            }
            obj = arrayList;
        } else {
            throw new IllegalArgumentException("Wrong object type used with protocol message reflection.");
        }
        if (obj instanceof zzfgg) {
            this.zzpgl = true;
        }
        this.zzpgk.zza((zzfhy<FieldDescriptorType, Object>) fielddescriptortype, (FieldDescriptorType) obj);
    }

    /* JADX WARNING: Code restructure failed: missing block: B:12:0x0026, code lost:
        if ((r3 instanceof com.google.android.gms.internal.zzfga) == false) goto L_0x001e;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:16:0x002f, code lost:
        if ((r3 instanceof byte[]) == false) goto L_0x001e;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:7:0x001b, code lost:
        if ((r3 instanceof com.google.android.gms.internal.zzfgg) == false) goto L_0x001e;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:8:0x001e, code lost:
        r0 = false;
     */
    /* JADX WARNING: Removed duplicated region for block: B:25:0x0046 A[RETURN] */
    /* JADX WARNING: Removed duplicated region for block: B:26:0x0047  */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private static void zza(com.google.android.gms.internal.zzfiy r2, java.lang.Object r3) {
        /*
            com.google.android.gms.internal.zzffz.checkNotNull(r3)
            int[] r0 = com.google.android.gms.internal.zzffr.zzpgn
            com.google.android.gms.internal.zzfjd r2 = r2.zzdad()
            int r2 = r2.ordinal()
            r2 = r0[r2]
            r0 = 1
            r1 = 0
            switch(r2) {
                case 1: goto L_0x0041;
                case 2: goto L_0x003e;
                case 3: goto L_0x003b;
                case 4: goto L_0x0038;
                case 5: goto L_0x0035;
                case 6: goto L_0x0032;
                case 7: goto L_0x0029;
                case 8: goto L_0x0020;
                case 9: goto L_0x0015;
                default: goto L_0x0014;
            }
        L_0x0014:
            goto L_0x0044
        L_0x0015:
            boolean r2 = r3 instanceof com.google.android.gms.internal.zzfhe
            if (r2 != 0) goto L_0x0043
            boolean r2 = r3 instanceof com.google.android.gms.internal.zzfgg
            if (r2 == 0) goto L_0x001e
            goto L_0x0043
        L_0x001e:
            r0 = 0
            goto L_0x0043
        L_0x0020:
            boolean r2 = r3 instanceof java.lang.Integer
            if (r2 != 0) goto L_0x0043
            boolean r2 = r3 instanceof com.google.android.gms.internal.zzfga
            if (r2 == 0) goto L_0x001e
            goto L_0x0043
        L_0x0029:
            boolean r2 = r3 instanceof com.google.android.gms.internal.zzfes
            if (r2 != 0) goto L_0x0043
            boolean r2 = r3 instanceof byte[]
            if (r2 == 0) goto L_0x001e
            goto L_0x0043
        L_0x0032:
            boolean r0 = r3 instanceof java.lang.String
            goto L_0x0043
        L_0x0035:
            boolean r0 = r3 instanceof java.lang.Boolean
            goto L_0x0043
        L_0x0038:
            boolean r0 = r3 instanceof java.lang.Double
            goto L_0x0043
        L_0x003b:
            boolean r0 = r3 instanceof java.lang.Float
            goto L_0x0043
        L_0x003e:
            boolean r0 = r3 instanceof java.lang.Long
            goto L_0x0043
        L_0x0041:
            boolean r0 = r3 instanceof java.lang.Integer
        L_0x0043:
            r1 = r0
        L_0x0044:
            if (r1 == 0) goto L_0x0047
            return
        L_0x0047:
            java.lang.IllegalArgumentException r2 = new java.lang.IllegalArgumentException
            java.lang.String r3 = "Wrong object type used with protocol message reflection."
            r2.<init>(r3)
            throw r2
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.zzffq.zza(com.google.android.gms.internal.zzfiy, java.lang.Object):void");
    }

    private static int zzb(zzffs<?> zzffs, Object obj) {
        zzfiy zzcxh = zzffs.zzcxh();
        int zzhq = zzffs.zzhq();
        if (!zzffs.zzcxj()) {
            return zza(zzcxh, zzhq, obj);
        }
        int i = 0;
        List<Object> list = (List) obj;
        if (zzffs.zzcxk()) {
            for (Object obj2 : list) {
                i += zzb(zzcxh, obj2);
            }
            return zzffg.zzlg(zzhq) + i + zzffg.zzlp(i);
        }
        for (Object obj3 : list) {
            i += zza(zzcxh, zzhq, obj3);
        }
        return i;
    }

    private static int zzb(zzfiy zzfiy, Object obj) {
        switch (zzffr.zzpgo[zzfiy.ordinal()]) {
            case 1:
                return zzffg.zzo(((Double) obj).doubleValue());
            case 2:
                return zzffg.zzg(((Float) obj).floatValue());
            case 3:
                return zzffg.zzcw(((Long) obj).longValue());
            case 4:
                return zzffg.zzcx(((Long) obj).longValue());
            case 5:
                return zzffg.zzlh(((Integer) obj).intValue());
            case 6:
                return zzffg.zzcz(((Long) obj).longValue());
            case 7:
                return zzffg.zzlk(((Integer) obj).intValue());
            case 8:
                return zzffg.zzde(((Boolean) obj).booleanValue());
            case 9:
                return zzffg.zzg((zzfhe) obj);
            case 10:
                return obj instanceof zzfgg ? zzffg.zza((zzfgg) obj) : zzffg.zzf((zzfhe) obj);
            case 11:
                return obj instanceof zzfes ? zzffg.zzaz((zzfes) obj) : zzffg.zztt((String) obj);
            case 12:
                return obj instanceof zzfes ? zzffg.zzaz((zzfes) obj) : zzffg.zzbd((byte[]) obj);
            case 13:
                return zzffg.zzli(((Integer) obj).intValue());
            case 14:
                return zzffg.zzll(((Integer) obj).intValue());
            case 15:
                return zzffg.zzda(((Long) obj).longValue());
            case 16:
                return zzffg.zzlj(((Integer) obj).intValue());
            case 17:
                return zzffg.zzcy(((Long) obj).longValue());
            case 18:
                return obj instanceof zzfga ? zzffg.zzlm(((zzfga) obj).zzhq()) : zzffg.zzlm(((Integer) obj).intValue());
            default:
                throw new RuntimeException("There is no way to get here, but the compiler thinks otherwise.");
        }
    }

    private static int zzb(Map.Entry<FieldDescriptorType, Object> entry) {
        FieldDescriptorType key = entry.getKey();
        Object value = entry.getValue();
        if (key.zzcxi() != zzfjd.MESSAGE || key.zzcxj() || key.zzcxk()) {
            return zzb((zzffs<?>) key, value);
        }
        boolean z = value instanceof zzfgg;
        int zzhq = entry.getKey().zzhq();
        return z ? zzffg.zzb(zzhq, (zzfgg) value) : zzffg.zzd(zzhq, (zzfhe) value);
    }

    public static <T extends zzffs<T>> zzffq<T> zzcxf() {
        return new zzffq<>();
    }

    public final /* synthetic */ Object clone() throws CloneNotSupportedException {
        zzffq zzffq = new zzffq();
        for (int i = 0; i < this.zzpgk.zzczj(); i++) {
            Map.Entry<FieldDescriptorType, Object> zzmb = this.zzpgk.zzmb(i);
            zzffq.zza((zzffq) zzmb.getKey(), zzmb.getValue());
        }
        for (Map.Entry<FieldDescriptorType, Object> entry : this.zzpgk.zzczk()) {
            zzffq.zza((zzffq) entry.getKey(), entry.getValue());
        }
        zzffq.zzpgl = this.zzpgl;
        return zzffq;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zzffq)) {
            return false;
        }
        return this.zzpgk.equals(((zzffq) obj).zzpgk);
    }

    public final int hashCode() {
        return this.zzpgk.hashCode();
    }

    public final Iterator<Map.Entry<FieldDescriptorType, Object>> iterator() {
        return this.zzpgl ? new zzfgj(this.zzpgk.entrySet().iterator()) : this.zzpgk.entrySet().iterator();
    }

    public final int zzcxg() {
        int i = 0;
        for (int i2 = 0; i2 < this.zzpgk.zzczj(); i2++) {
            i += zzb(this.zzpgk.zzmb(i2));
        }
        for (Map.Entry<FieldDescriptorType, Object> entry : this.zzpgk.zzczk()) {
            i += zzb(entry);
        }
        return i;
    }
}
