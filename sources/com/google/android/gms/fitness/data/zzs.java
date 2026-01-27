package com.google.android.gms.fitness.data;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.fitness.data.Goal;
import com.google.android.gms.internal.zzbfn;
import java.util.ArrayList;

/* loaded from: classes.dex */
public final class zzs implements Parcelable.Creator<Goal> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Goal createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        ArrayList arrayList = new ArrayList();
        long j = 0;
        Goal.Recurrence recurrence = null;
        Goal.MetricObjective metricObjective = null;
        Goal.DurationObjective durationObjective = null;
        Goal.FrequencyObjective frequencyObjective = null;
        int i = 0;
        long j2 = 0;
        int i2 = 0;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i3 = 65535 & readInt;
            if (i3 != 1000) {
                switch (i3) {
                    case 1:
                        j2 = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 2:
                        j = zzbfn.zzi(parcel, readInt);
                        continue;
                    case 3:
                        zzbfn.zza(parcel, readInt, arrayList, getClass().getClassLoader());
                        continue;
                    case 4:
                        recurrence = (Goal.Recurrence) zzbfn.zza(parcel, readInt, Goal.Recurrence.CREATOR);
                        continue;
                    case 5:
                        i = zzbfn.zzg(parcel, readInt);
                        continue;
                    case 6:
                        metricObjective = (Goal.MetricObjective) zzbfn.zza(parcel, readInt, Goal.MetricObjective.CREATOR);
                        continue;
                    case 7:
                        durationObjective = (Goal.DurationObjective) zzbfn.zza(parcel, readInt, Goal.DurationObjective.CREATOR);
                        continue;
                    case 8:
                        frequencyObjective = (Goal.FrequencyObjective) zzbfn.zza(parcel, readInt, Goal.FrequencyObjective.CREATOR);
                        continue;
                    default:
                        zzbfn.zzb(parcel, readInt);
                        continue;
                }
            } else {
                i2 = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new Goal(i2, j2, j, arrayList, recurrence, i, metricObjective, durationObjective, frequencyObjective);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ Goal[] newArray(int i) {
        return new Goal[i];
    }
}
