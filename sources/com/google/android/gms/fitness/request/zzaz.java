package com.google.android.gms.fitness.request;

import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.fitness.data.Session;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import com.google.android.gms.internal.zzbyf;
import com.google.android.gms.internal.zzbyg;
import java.util.Arrays;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public final class zzaz extends zzbfm {
    public static final Parcelable.Creator<zzaz> CREATOR = new zzba();
    private final int zzeck;
    private final Session zzgzp;
    private final zzbyf zzhgc;

    /* access modifiers changed from: package-private */
    public zzaz(int i, Session session, IBinder iBinder) {
        this.zzeck = i;
        this.zzgzp = session;
        this.zzhgc = zzbyg.zzba(iBinder);
    }

    public zzaz(Session session, zzbyf zzbyf) {
        zzbq.checkArgument(session.getStartTime(TimeUnit.MILLISECONDS) < System.currentTimeMillis(), "Cannot start a session in the future");
        zzbq.checkArgument(session.isOngoing(), "Cannot start a session which has already ended");
        this.zzeck = 3;
        this.zzgzp = session;
        this.zzhgc = zzbyf;
    }

    @Override // java.lang.Object
    public final boolean equals(Object obj) {
        if (obj != this) {
            return (obj instanceof zzaz) && zzbg.equal(this.zzgzp, ((zzaz) obj).zzgzp);
        }
        return true;
    }

    @Override // java.lang.Object
    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.zzgzp});
    }

    @Override // java.lang.Object
    public final String toString() {
        return zzbg.zzx(this).zzg("session", this.zzgzp).toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, (Parcelable) this.zzgzp, i, false);
        zzbyf zzbyf = this.zzhgc;
        zzbfp.zza(parcel, 2, zzbyf == null ? null : zzbyf.asBinder(), false);
        zzbfp.zzc(parcel, 1000, this.zzeck);
        zzbfp.zzai(parcel, zze);
    }
}
