package com.google.android.gms.fitness.data;

import com.google.android.gms.internal.zzbuv;
import com.google.android.gms.internal.zzbuw;
import java.util.concurrent.TimeUnit;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzf implements zzbuv<DataPoint, DataType> {
    public static final zzf zzhae = new zzf();

    private zzf() {
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, java.util.concurrent.TimeUnit] */
    @Override // com.google.android.gms.internal.zzbuv
    public final /* synthetic */ long zza(DataPoint dataPoint, TimeUnit timeUnit) {
        DataPoint dataPoint2 = dataPoint;
        return dataPoint2.getEndTime(timeUnit) - dataPoint2.getStartTime(timeUnit);
    }

    /* Return type fixed from 'java.lang.Object' to match base method */
    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.internal.zzbuv
    public final /* synthetic */ DataType zzaa(DataPoint dataPoint) {
        return dataPoint.getDataType();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.internal.zzbuv
    public final /* synthetic */ String zzab(DataPoint dataPoint) {
        return dataPoint.getDataType().getName();
    }

    @Override // com.google.android.gms.internal.zzbuv
    public final zzbuw<DataType> zzaqe() {
        return zzg.zzhaf;
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, int] */
    @Override // com.google.android.gms.internal.zzbuv
    public final /* synthetic */ double zzb(DataPoint dataPoint, int i) {
        return (double) dataPoint.zzdb(i).asFloat();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, int] */
    @Override // com.google.android.gms.internal.zzbuv
    public final /* synthetic */ int zzc(DataPoint dataPoint, int i) {
        return dataPoint.zzdb(i).asInt();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, int] */
    @Override // com.google.android.gms.internal.zzbuv
    public final /* synthetic */ boolean zzd(DataPoint dataPoint, int i) {
        return dataPoint.zzdb(i).isSet();
    }
}
