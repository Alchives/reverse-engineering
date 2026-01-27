package com.google.android.gms.fitness.data;

import com.google.android.gms.internal.zzbuw;

/* loaded from: classes.dex */
final class zzg implements zzbuw<DataType> {
    public static final zzg zzhaf = new zzg();

    private zzg() {
    }

    private static Field zza(DataType dataType, int i) {
        return dataType.getFields().get(i);
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.internal.zzbuw
    public final /* synthetic */ int zzac(DataType dataType) {
        return dataType.getFields().size();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object] */
    @Override // com.google.android.gms.internal.zzbuw
    public final /* synthetic */ String zzad(DataType dataType) {
        return dataType.getName();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, int] */
    @Override // com.google.android.gms.internal.zzbuw
    public final /* synthetic */ int zze(DataType dataType, int i) {
        return zza(dataType, i).getFormat();
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, int] */
    @Override // com.google.android.gms.internal.zzbuw
    public final /* synthetic */ boolean zzf(DataType dataType, int i) {
        return Boolean.TRUE.equals(zza(dataType, i).isOptional());
    }

    /* JADX DEBUG: Method arguments types fixed to match base method, original types: [java.lang.Object, int] */
    @Override // com.google.android.gms.internal.zzbuw
    public final /* synthetic */ String zzg(DataType dataType, int i) {
        return zza(dataType, i).getName();
    }

    @Override // com.google.android.gms.internal.zzbuw
    public final boolean zzhe(String str) {
        return zzm.zzhf(str) != null;
    }
}
