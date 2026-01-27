package com.google.android.gms.fitness.data;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.collection.ArrayMap;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.common.util.zzl;
import com.google.android.gms.fitness.zza;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.TreeMap;

/* loaded from: classes.dex */
public final class Value extends zzbfm {
    public static final Parcelable.Creator<Value> CREATOR = new zzai();
    private final int format;
    private float value;
    private final int versionCode;
    private String zzgcc;
    private boolean zzhea;
    private Map<String, MapValue> zzheb;
    private int[] zzhec;
    private float[] zzhed;
    private byte[] zzhee;

    public Value(int i) {
        this(3, i, false, 0.0f, null, null, null, null, null);
    }

    /* access modifiers changed from: package-private */
    public Value(int i, int i2, boolean z, float f, String str, Bundle bundle, int[] iArr, float[] fArr, byte[] bArr) {
        ArrayMap arrayMap;
        this.versionCode = i;
        this.format = i2;
        this.zzhea = z;
        this.value = f;
        this.zzgcc = str;
        if (bundle == null) {
            arrayMap = null;
        } else {
            bundle.setClassLoader(MapValue.class.getClassLoader());
            arrayMap = new ArrayMap(bundle.size());
            for (String str2 : bundle.keySet()) {
                arrayMap.put(str2, (MapValue) bundle.getParcelable(str2));
            }
        }
        this.zzheb = arrayMap;
        this.zzhec = iArr;
        this.zzhed = fArr;
        this.zzhee = bArr;
    }

    public final String asActivity() {
        return zza.getName(asInt());
    }

    public final float asFloat() {
        zzbq.zza(this.format == 2, "Value is not in float format");
        return this.value;
    }

    public final int asInt() {
        boolean z = true;
        if (this.format != 1) {
            z = false;
        }
        zzbq.zza(z, "Value is not in int format");
        return Float.floatToRawIntBits(this.value);
    }

    public final String asString() {
        zzbq.zza(this.format == 3, "Value is not in string format");
        return this.zzgcc;
    }

    public final void clearKey(String str) {
        zzbq.zza(this.format == 4, "Attempting to set a key's value to a field that is not in FLOAT_MAP format.  Please check the data type definition and use the right format.");
        Map<String, MapValue> map = this.zzheb;
        if (map != null) {
            map.remove(str);
        }
    }

    /* JADX WARNING: Code restructure failed: missing block: B:12:0x001f, code lost:
        if (r5.value == r6.value) goto L_0x005e;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:20:0x0051, code lost:
        if (r5.value == r6.value) goto L_0x005e;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:22:0x005c, code lost:
        if (asInt() == r6.asInt()) goto L_0x005e;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:23:0x005e, code lost:
        r6 = true;
     */
    @Override // java.lang.Object
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public final boolean equals(java.lang.Object r6) {
        /*
            r5 = this;
            r0 = 1
            if (r5 == r6) goto L_0x0065
            boolean r1 = r6 instanceof com.google.android.gms.fitness.data.Value
            r2 = 0
            if (r1 == 0) goto L_0x0064
            com.google.android.gms.fitness.data.Value r6 = (com.google.android.gms.fitness.data.Value) r6
            int r1 = r5.format
            int r3 = r6.format
            if (r1 != r3) goto L_0x0060
            boolean r3 = r5.zzhea
            boolean r4 = r6.zzhea
            if (r3 != r4) goto L_0x0060
            switch(r1) {
                case 1: goto L_0x0054;
                case 2: goto L_0x004b;
                case 3: goto L_0x0042;
                case 4: goto L_0x003d;
                case 5: goto L_0x0034;
                case 6: goto L_0x002b;
                case 7: goto L_0x0022;
                default: goto L_0x0019;
            }
        L_0x0019:
            float r1 = r5.value
            float r6 = r6.value
            int r6 = (r1 > r6 ? 1 : (r1 == r6 ? 0 : -1))
            if (r6 != 0) goto L_0x0060
            goto L_0x005e
        L_0x0022:
            byte[] r1 = r5.zzhee
            byte[] r6 = r6.zzhee
            boolean r6 = java.util.Arrays.equals(r1, r6)
            goto L_0x0061
        L_0x002b:
            float[] r1 = r5.zzhed
            float[] r6 = r6.zzhed
            boolean r6 = java.util.Arrays.equals(r1, r6)
            goto L_0x0061
        L_0x0034:
            int[] r1 = r5.zzhec
            int[] r6 = r6.zzhec
            boolean r6 = java.util.Arrays.equals(r1, r6)
            goto L_0x0061
        L_0x003d:
            java.util.Map<java.lang.String, com.google.android.gms.fitness.data.MapValue> r1 = r5.zzheb
            java.util.Map<java.lang.String, com.google.android.gms.fitness.data.MapValue> r6 = r6.zzheb
            goto L_0x0046
        L_0x0042:
            java.lang.String r1 = r5.zzgcc
            java.lang.String r6 = r6.zzgcc
        L_0x0046:
            boolean r6 = com.google.android.gms.common.internal.zzbg.equal(r1, r6)
            goto L_0x0061
        L_0x004b:
            float r1 = r5.value
            float r6 = r6.value
            int r6 = (r1 > r6 ? 1 : (r1 == r6 ? 0 : -1))
            if (r6 != 0) goto L_0x0060
            goto L_0x005e
        L_0x0054:
            int r1 = r5.asInt()
            int r6 = r6.asInt()
            if (r1 != r6) goto L_0x0060
        L_0x005e:
            r6 = 1
            goto L_0x0061
        L_0x0060:
            r6 = 0
        L_0x0061:
            if (r6 == 0) goto L_0x0064
            goto L_0x0065
        L_0x0064:
            return r2
        L_0x0065:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.fitness.data.Value.equals(java.lang.Object):boolean");
    }

    public final int getFormat() {
        return this.format;
    }

    public final Float getKeyValue(String str) {
        zzbq.zza(this.format == 4, "Value is not in float map format");
        Map<String, MapValue> map = this.zzheb;
        if (map == null || !map.containsKey(str)) {
            return null;
        }
        return Float.valueOf(this.zzheb.get(str).asFloat());
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.value), this.zzgcc, this.zzheb, this.zzhec, this.zzhed, this.zzhee});
    }

    public final boolean isSet() {
        return this.zzhea;
    }

    public final void setActivity(String str) {
        setInt(zza.zzhc(str));
    }

    public final void setFloat(float f) {
        zzbq.zza(this.format == 2, "Attempting to set an float value to a field that is not in FLOAT format.  Please check the data type definition and use the right format.");
        this.zzhea = true;
        this.value = f;
    }

    public final void setInt(int i) {
        zzbq.zza(this.format == 1, "Attempting to set an int value to a field that is not in INT32 format.  Please check the data type definition and use the right format.");
        this.zzhea = true;
        this.value = Float.intBitsToFloat(i);
    }

    public final void setKeyValue(String str, float f) {
        zzbq.zza(this.format == 4, "Attempting to set a key's value to a field that is not in FLOAT_MAP format.  Please check the data type definition and use the right format.");
        this.zzhea = true;
        if (this.zzheb == null) {
            this.zzheb = new HashMap();
        }
        this.zzheb.put(str, new MapValue(2, f));
    }

    public final void setString(String str) {
        zzbq.zza(this.format == 3, "Attempting to set a string value to a field that is not in STRING format.  Please check the data type definition and use the right format.");
        this.zzhea = true;
        this.zzgcc = str;
    }

    @Override // java.lang.Object
    public final String toString() {
        if (!this.zzhea) {
            return "unset";
        }
        switch (this.format) {
            case 1:
                return Integer.toString(asInt());
            case 2:
                return Float.toString(this.value);
            case 3:
                return this.zzgcc;
            case 4:
                return new TreeMap(this.zzheb).toString();
            case 5:
                return Arrays.toString(this.zzhec);
            case 6:
                return Arrays.toString(this.zzhed);
            case 7:
                byte[] bArr = this.zzhee;
                return zzl.zza(bArr, 0, bArr.length, false);
            default:
                return "unknown";
        }
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        Bundle bundle;
        int zze = zzbfp.zze(parcel);
        zzbfp.zzc(parcel, 1, getFormat());
        zzbfp.zza(parcel, 2, isSet());
        zzbfp.zza(parcel, 3, this.value);
        zzbfp.zza(parcel, 4, this.zzgcc, false);
        if (this.zzheb == null) {
            bundle = null;
        } else {
            bundle = new Bundle(this.zzheb.size());
            for (Map.Entry<String, MapValue> entry : this.zzheb.entrySet()) {
                bundle.putParcelable(entry.getKey(), entry.getValue());
            }
        }
        zzbfp.zza(parcel, 5, bundle, false);
        zzbfp.zza(parcel, 6, this.zzhec, false);
        zzbfp.zza(parcel, 7, this.zzhed, false);
        zzbfp.zzc(parcel, 1000, this.versionCode);
        zzbfp.zza(parcel, 8, this.zzhee, false);
        zzbfp.zzai(parcel, zze);
    }
}
