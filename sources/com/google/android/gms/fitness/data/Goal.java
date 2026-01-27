package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.common.internal.zzbi;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.fitness.zza;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.Calendar;
import java.util.List;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class Goal extends zzbfm {
    public static final Parcelable.Creator<Goal> CREATOR = new zzs();
    public static final int OBJECTIVE_TYPE_DURATION = 2;
    public static final int OBJECTIVE_TYPE_FREQUENCY = 3;
    public static final int OBJECTIVE_TYPE_METRIC = 1;
    private final int versionCode;
    private final long zzhcw;
    private final long zzhcx;
    private final List<Integer> zzhcy;
    private final Recurrence zzhcz;
    private final int zzhda;
    private final MetricObjective zzhdb;
    private final DurationObjective zzhdc;
    private final FrequencyObjective zzhdd;

    /* loaded from: classes.dex */
    public static class DurationObjective extends zzbfm {
        public static final Parcelable.Creator<DurationObjective> CREATOR = new zzp();
        private final int versionCode;
        private final long zzhde;

        /* access modifiers changed from: package-private */
        public DurationObjective(int i, long j) {
            this.versionCode = i;
            this.zzhde = j;
        }

        public DurationObjective(long j, TimeUnit timeUnit) {
            this(1, timeUnit.toNanos(j));
        }

        @Override // java.lang.Object
        public boolean equals(Object obj) {
            if (this != obj) {
                if (obj instanceof DurationObjective) {
                    if (this.zzhde == ((DurationObjective) obj).zzhde) {
                    }
                }
                return false;
            }
            return true;
        }

        public long getDuration(TimeUnit timeUnit) {
            return timeUnit.convert(this.zzhde, TimeUnit.NANOSECONDS);
        }

        @Override // java.lang.Object
        public int hashCode() {
            return (int) this.zzhde;
        }

        @Override // java.lang.Object
        public String toString() {
            return zzbg.zzx(this).zzg("duration", Long.valueOf(this.zzhde)).toString();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            int zze = zzbfp.zze(parcel);
            zzbfp.zza(parcel, 1, this.zzhde);
            zzbfp.zzc(parcel, 1000, this.versionCode);
            zzbfp.zzai(parcel, zze);
        }
    }

    /* loaded from: classes.dex */
    public static class FrequencyObjective extends zzbfm {
        public static final Parcelable.Creator<FrequencyObjective> CREATOR = new zzr();
        private final int frequency;
        private final int versionCode;

        public FrequencyObjective(int i) {
            this(1, i);
        }

        /* access modifiers changed from: package-private */
        public FrequencyObjective(int i, int i2) {
            this.versionCode = i;
            this.frequency = i2;
        }

        @Override // java.lang.Object
        public boolean equals(Object obj) {
            if (this != obj) {
                return (obj instanceof FrequencyObjective) && this.frequency == ((FrequencyObjective) obj).frequency;
            }
            return true;
        }

        public int getFrequency() {
            return this.frequency;
        }

        @Override // java.lang.Object
        public int hashCode() {
            return this.frequency;
        }

        @Override // java.lang.Object
        public String toString() {
            return zzbg.zzx(this).zzg("frequency", Integer.valueOf(this.frequency)).toString();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            int zze = zzbfp.zze(parcel);
            zzbfp.zzc(parcel, 1, getFrequency());
            zzbfp.zzc(parcel, 1000, this.versionCode);
            zzbfp.zzai(parcel, zze);
        }
    }

    /* loaded from: classes.dex */
    public static class MetricObjective extends zzbfm {
        public static final Parcelable.Creator<MetricObjective> CREATOR = new zzx();
        private final double value;
        private final int versionCode;
        private final String zzhdf;
        private final double zzhdg;

        /* access modifiers changed from: package-private */
        public MetricObjective(int i, String str, double d, double d2) {
            this.versionCode = i;
            this.zzhdf = str;
            this.value = d;
            this.zzhdg = d2;
        }

        public MetricObjective(String str, double d) {
            this(1, str, d, 0.0d);
        }

        @Override // java.lang.Object
        public boolean equals(Object obj) {
            if (this != obj) {
                if (obj instanceof MetricObjective) {
                    MetricObjective metricObjective = (MetricObjective) obj;
                    if (zzbg.equal(this.zzhdf, metricObjective.zzhdf) && this.value == metricObjective.value && this.zzhdg == metricObjective.zzhdg) {
                    }
                }
                return false;
            }
            return true;
        }

        public String getDataTypeName() {
            return this.zzhdf;
        }

        public double getValue() {
            return this.value;
        }

        @Override // java.lang.Object
        public int hashCode() {
            return this.zzhdf.hashCode();
        }

        @Override // java.lang.Object
        public String toString() {
            return zzbg.zzx(this).zzg("dataTypeName", this.zzhdf).zzg("value", Double.valueOf(this.value)).zzg("initialValue", Double.valueOf(this.zzhdg)).toString();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            int zze = zzbfp.zze(parcel);
            zzbfp.zza(parcel, 1, getDataTypeName(), false);
            zzbfp.zza(parcel, 2, getValue());
            zzbfp.zza(parcel, 3, this.zzhdg);
            zzbfp.zzc(parcel, 1000, this.versionCode);
            zzbfp.zzai(parcel, zze);
        }
    }

    /* loaded from: classes.dex */
    public static class MismatchedGoalException extends IllegalStateException {
        public MismatchedGoalException(String str) {
            super(str);
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface ObjectiveType {
    }

    /* loaded from: classes.dex */
    public static class Recurrence extends zzbfm {
        public static final Parcelable.Creator<Recurrence> CREATOR = new zzab();
        public static final int UNIT_DAY = 1;
        public static final int UNIT_MONTH = 3;
        public static final int UNIT_WEEK = 2;
        private final int count;
        private final int versionCode;
        private final int zzhdh;

        @Retention(RetentionPolicy.SOURCE)
        /* loaded from: classes.dex */
        public @interface RecurrenceUnit {
        }

        public Recurrence(int i, int i2) {
            this(1, i, i2);
        }

        /* access modifiers changed from: package-private */
        public Recurrence(int i, int i2, int i3) {
            this.versionCode = i;
            this.count = i2;
            zzbq.checkState(i3 > 0 && i3 <= 3);
            this.zzhdh = i3;
        }

        @Override // java.lang.Object
        public boolean equals(Object obj) {
            if (this != obj) {
                if (obj instanceof Recurrence) {
                    Recurrence recurrence = (Recurrence) obj;
                    if (this.count == recurrence.count && this.zzhdh == recurrence.zzhdh) {
                    }
                }
                return false;
            }
            return true;
        }

        public int getCount() {
            return this.count;
        }

        public int getUnit() {
            return this.zzhdh;
        }

        @Override // java.lang.Object
        public int hashCode() {
            return this.zzhdh;
        }

        @Override // java.lang.Object
        public String toString() {
            String str;
            zzbi zzg = zzbg.zzx(this).zzg("count", Integer.valueOf(this.count));
            int i = this.zzhdh;
            if (i == 1) {
                str = "day";
            } else if (i == 2) {
                str = "week";
            } else if (i == 3) {
                str = "month";
            } else {
                throw new IllegalArgumentException("invalid unit value");
            }
            return zzg.zzg("unit", str).toString();
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            int zze = zzbfp.zze(parcel);
            zzbfp.zzc(parcel, 1, getCount());
            zzbfp.zzc(parcel, 2, getUnit());
            zzbfp.zzc(parcel, 1000, this.versionCode);
            zzbfp.zzai(parcel, zze);
        }
    }

    /* access modifiers changed from: package-private */
    public Goal(int i, long j, long j2, List<Integer> list, Recurrence recurrence, int i2, MetricObjective metricObjective, DurationObjective durationObjective, FrequencyObjective frequencyObjective) {
        this.versionCode = i;
        this.zzhcw = j;
        this.zzhcx = j2;
        this.zzhcy = list;
        this.zzhcz = recurrence;
        this.zzhda = i2;
        this.zzhdb = metricObjective;
        this.zzhdc = durationObjective;
        this.zzhdd = frequencyObjective;
    }

    private static String zzde(int i) {
        if (i == 0) {
            return "unknown";
        }
        if (i == 1) {
            return "metric";
        }
        if (i == 2) {
            return "duration";
        }
        if (i == 3) {
            return "frequency";
        }
        throw new IllegalArgumentException("invalid objective type value");
    }

    private final void zzdf(int i) throws MismatchedGoalException {
        if (i != this.zzhda) {
            throw new MismatchedGoalException(String.format("%s goal does not have %s objective", zzde(this.zzhda), zzde(i)));
        }
    }

    @Override // java.lang.Object
    public boolean equals(Object obj) {
        if (this != obj) {
            if (obj instanceof Goal) {
                Goal goal = (Goal) obj;
                if (this.zzhcw == goal.zzhcw && this.zzhcx == goal.zzhcx && zzbg.equal(this.zzhcy, goal.zzhcy) && zzbg.equal(this.zzhcz, goal.zzhcz) && this.zzhda == goal.zzhda && zzbg.equal(this.zzhdb, goal.zzhdb) && zzbg.equal(this.zzhdc, goal.zzhdc) && zzbg.equal(this.zzhdd, goal.zzhdd)) {
                }
            }
            return false;
        }
        return true;
    }

    public String getActivityName() {
        if (this.zzhcy.isEmpty() || this.zzhcy.size() > 1) {
            return null;
        }
        return zza.getName(this.zzhcy.get(0).intValue());
    }

    public long getCreateTime(TimeUnit timeUnit) {
        return timeUnit.convert(this.zzhcw, TimeUnit.NANOSECONDS);
    }

    public DurationObjective getDurationObjective() {
        zzdf(2);
        return this.zzhdc;
    }

    public long getEndTime(Calendar calendar, TimeUnit timeUnit) {
        long j;
        TimeUnit timeUnit2;
        if (this.zzhcz != null) {
            Calendar instance = Calendar.getInstance();
            instance.setTime(calendar.getTime());
            int i = this.zzhcz.zzhdh;
            if (i == 1) {
                instance.add(5, 1);
            } else if (i == 2) {
                instance.add(4, 1);
                instance.set(7, 2);
            } else if (i == 3) {
                instance.add(2, 1);
                instance.set(5, 1);
            } else {
                throw new IllegalArgumentException(new StringBuilder(24).append("Invalid unit ").append(this.zzhcz.zzhdh).toString());
            }
            instance.set(11, 0);
            j = instance.getTimeInMillis();
            timeUnit2 = TimeUnit.MILLISECONDS;
        } else {
            j = this.zzhcx;
            timeUnit2 = TimeUnit.NANOSECONDS;
        }
        return timeUnit.convert(j, timeUnit2);
    }

    public FrequencyObjective getFrequencyObjective() {
        zzdf(3);
        return this.zzhdd;
    }

    public MetricObjective getMetricObjective() {
        zzdf(1);
        return this.zzhdb;
    }

    public int getObjectiveType() {
        return this.zzhda;
    }

    public Recurrence getRecurrence() {
        return this.zzhcz;
    }

    public long getStartTime(Calendar calendar, TimeUnit timeUnit) {
        long j;
        TimeUnit timeUnit2;
        if (this.zzhcz != null) {
            Calendar instance = Calendar.getInstance();
            instance.setTime(calendar.getTime());
            int i = this.zzhcz.zzhdh;
            if (i != 1) {
                if (i == 2) {
                    instance.set(7, 2);
                } else if (i == 3) {
                    instance.set(5, 1);
                } else {
                    throw new IllegalArgumentException(new StringBuilder(24).append("Invalid unit ").append(this.zzhcz.zzhdh).toString());
                }
            }
            instance.set(11, 0);
            j = instance.getTimeInMillis();
            timeUnit2 = TimeUnit.MILLISECONDS;
        } else {
            j = this.zzhcw;
            timeUnit2 = TimeUnit.NANOSECONDS;
        }
        return timeUnit.convert(j, timeUnit2);
    }

    @Override // java.lang.Object
    public int hashCode() {
        return this.zzhda;
    }

    @Override // java.lang.Object
    public String toString() {
        return zzbg.zzx(this).zzg("activity", getActivityName()).zzg("recurrence", this.zzhcz).zzg("metricObjective", this.zzhdb).zzg("durationObjective", this.zzhdc).zzg("frequencyObjective", this.zzhdd).toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, this.zzhcw);
        zzbfp.zza(parcel, 2, this.zzhcx);
        zzbfp.zzd(parcel, 3, this.zzhcy, false);
        zzbfp.zza(parcel, 4, (Parcelable) getRecurrence(), i, false);
        zzbfp.zzc(parcel, 5, getObjectiveType());
        zzbfp.zza(parcel, 6, (Parcelable) this.zzhdb, i, false);
        zzbfp.zza(parcel, 7, (Parcelable) this.zzhdc, i, false);
        zzbfp.zzc(parcel, 1000, this.versionCode);
        zzbfp.zza(parcel, 8, (Parcelable) this.zzhdd, i, false);
        zzbfp.zzai(parcel, zze);
    }
}
