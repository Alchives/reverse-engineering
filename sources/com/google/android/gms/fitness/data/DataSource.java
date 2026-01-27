package com.google.android.gms.fitness.data;

import android.content.Context;
import android.content.Intent;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbfr;

/* loaded from: classes.dex */
public class DataSource extends zzbfm {
    public static final int DATA_QUALITY_BLOOD_GLUCOSE_ISO151972003 = 8;
    public static final int DATA_QUALITY_BLOOD_GLUCOSE_ISO151972013 = 9;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_AAMI = 3;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_BHS_A_A = 4;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_BHS_A_B = 5;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_BHS_B_A = 6;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_BHS_B_B = 7;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_ESH2002 = 1;
    public static final int DATA_QUALITY_BLOOD_PRESSURE_ESH2010 = 2;
    public static final String EXTRA_DATA_SOURCE = "vnd.google.fitness.data_source";
    public static final int TYPE_DERIVED = 1;
    public static final int TYPE_RAW = 0;
    private final String name;
    private final int type;
    private final int versionCode;
    private final DataType zzgzg;
    private final Device zzhaq;
    private final zzb zzhar;
    private final String zzhas;
    private final int[] zzhat;
    private final String zzhau;
    private static final int[] zzhap = new int[0];
    public static final Parcelable.Creator<DataSource> CREATOR = new zzk();

    /* loaded from: classes.dex */
    public static final class Builder {
        private String name;
        private DataType zzgzg;
        private Device zzhaq;
        private zzb zzhar;
        private int[] zzhat;
        private int type = -1;
        private String zzhas = "";

        public final DataSource build() {
            boolean z = true;
            zzbq.zza(this.zzgzg != null, "Must set data type");
            if (this.type < 0) {
                z = false;
            }
            zzbq.zza(z, "Must set data source type");
            return new DataSource(this);
        }

        public final Builder setAppPackageName(Context context) {
            return setAppPackageName(context.getPackageName());
        }

        public final Builder setAppPackageName(String str) {
            this.zzhar = zzb.zzhd(str);
            return this;
        }

        public final Builder setDataQualityStandards(int... iArr) {
            this.zzhat = iArr;
            return this;
        }

        public final Builder setDataType(DataType dataType) {
            this.zzgzg = dataType;
            return this;
        }

        public final Builder setDevice(Device device) {
            this.zzhaq = device;
            return this;
        }

        public final Builder setName(String str) {
            this.name = str;
            return this;
        }

        public final Builder setStreamName(String str) {
            zzbq.checkArgument(str != null, "Must specify a valid stream name");
            this.zzhas = str;
            return this;
        }

        public final Builder setType(int i) {
            this.type = i;
            return this;
        }
    }

    /* access modifiers changed from: package-private */
    public DataSource(int i, DataType dataType, String str, int i2, Device device, zzb zzb, String str2, int[] iArr) {
        this.versionCode = i;
        this.zzgzg = dataType;
        this.type = i2;
        this.name = str;
        this.zzhaq = device;
        this.zzhar = zzb;
        this.zzhas = str2;
        this.zzhau = zzaqm();
        this.zzhat = iArr == null ? zzhap : iArr;
    }

    private DataSource(Builder builder) {
        this.versionCode = 3;
        this.zzgzg = builder.zzgzg;
        this.type = builder.type;
        this.name = builder.name;
        this.zzhaq = builder.zzhaq;
        this.zzhar = builder.zzhar;
        this.zzhas = builder.zzhas;
        this.zzhau = zzaqm();
        this.zzhat = builder.zzhat;
    }

    public static DataSource extract(Intent intent) {
        if (intent == null) {
            return null;
        }
        return (DataSource) zzbfr.zza(intent, EXTRA_DATA_SOURCE, CREATOR);
    }

    private final String getTypeString() {
        int i = this.type;
        return i != 0 ? i != 2 ? i != 3 ? "derived" : "converted" : "cleaned" : "raw";
    }

    private final String zzaqm() {
        StringBuilder sb = new StringBuilder();
        sb.append(getTypeString());
        sb.append(":").append(this.zzgzg.getName());
        if (this.zzhar != null) {
            sb.append(":").append(this.zzhar.getPackageName());
        }
        if (this.zzhaq != null) {
            sb.append(":").append(this.zzhaq.getStreamIdentifier());
        }
        if (this.zzhas != null) {
            sb.append(":").append(this.zzhas);
        }
        return sb.toString();
    }

    public static String zzdd(int i) {
        switch (i) {
            case 1:
                return "blood_pressure_esh2002";
            case 2:
                return "blood_pressure_esh2010";
            case 3:
                return "blood_pressure_aami";
            case 4:
                return "blood_pressure_bhs_a_a";
            case 5:
                return "blood_pressure_bhs_a_b";
            case 6:
                return "blood_pressure_bhs_b_a";
            case 7:
                return "blood_pressure_bhs_b_b";
            case 8:
                return "blood_glucose_iso151972003";
            case 9:
                return "blood_glucose_iso151972013";
            default:
                return "unknown";
        }
    }

    @Override // java.lang.Object
    public boolean equals(Object obj) {
        if (this != obj) {
            return (obj instanceof DataSource) && this.zzhau.equals(((DataSource) obj).zzhau);
        }
        return true;
    }

    public String getAppPackageName() {
        zzb zzb = this.zzhar;
        if (zzb == null) {
            return null;
        }
        return zzb.getPackageName();
    }

    public int[] getDataQualityStandards() {
        return this.zzhat;
    }

    public DataType getDataType() {
        return this.zzgzg;
    }

    public Device getDevice() {
        return this.zzhaq;
    }

    public String getName() {
        return this.name;
    }

    public String getStreamIdentifier() {
        return this.zzhau;
    }

    public String getStreamName() {
        return this.zzhas;
    }

    public int getType() {
        return this.type;
    }

    @Override // java.lang.Object
    public int hashCode() {
        return this.zzhau.hashCode();
    }

    public final String toDebugString() {
        String str;
        String str2;
        int i = this.type;
        String str3 = i != 0 ? i != 1 ? i != 2 ? i != 3 ? "?" : "v" : "c" : "d" : "r";
        String zzaqp = this.zzgzg.zzaqp();
        zzb zzb = this.zzhar;
        String str4 = "";
        if (zzb == null) {
            str = str4;
        } else if (zzb.equals(zzb.zzgzu)) {
            str = ":gms";
        } else {
            String valueOf = String.valueOf(this.zzhar.getPackageName());
            str = valueOf.length() != 0 ? ":".concat(valueOf) : new String(":");
        }
        Device device = this.zzhaq;
        if (device != null) {
            String model = device.getModel();
            String uid = this.zzhaq.getUid();
            str2 = new StringBuilder(String.valueOf(model).length() + 2 + String.valueOf(uid).length()).append(":").append(model).append(":").append(uid).toString();
        } else {
            str2 = str4;
        }
        String str5 = this.zzhas;
        if (str5 != null) {
            String valueOf2 = String.valueOf(str5);
            str4 = valueOf2.length() != 0 ? ":".concat(valueOf2) : new String(":");
        }
        return new StringBuilder(str3.length() + 1 + String.valueOf(zzaqp).length() + String.valueOf(str).length() + String.valueOf(str2).length() + String.valueOf(str4).length()).append(str3).append(":").append(zzaqp).append(str).append(str2).append(str4).toString();
    }

    @Override // java.lang.Object
    public String toString() {
        StringBuilder sb = new StringBuilder("DataSource{");
        sb.append(getTypeString());
        if (this.name != null) {
            sb.append(":").append(this.name);
        }
        if (this.zzhar != null) {
            sb.append(":").append(this.zzhar);
        }
        if (this.zzhaq != null) {
            sb.append(":").append(this.zzhaq);
        }
        if (this.zzhas != null) {
            sb.append(":").append(this.zzhas);
        }
        sb.append(":").append(this.zzgzg);
        return sb.append("}").toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) getDataType(), i, false);
        zzbfp.zza(parcel, 2, getName(), false);
        zzbfp.zzc(parcel, 3, getType());
        zzbfp.zza(parcel, 4, (Parcelable) getDevice(), i, false);
        zzbfp.zza(parcel, 5, (Parcelable) this.zzhar, i, false);
        zzbfp.zza(parcel, 6, getStreamName(), false);
        zzbfp.zzc(parcel, 1000, this.versionCode);
        zzbfp.zza(parcel, 8, getDataQualityStandards(), false);
        zzbfp.zzai(parcel, zze);
    }

    public final zzb zzaql() {
        return this.zzhar;
    }
}
