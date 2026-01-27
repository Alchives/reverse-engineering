package com.google.android.gms.internal;

import android.app.PendingIntent;
import android.location.Location;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.location.GeofencingRequest;
import com.google.android.gms.location.LocationAvailability;
import com.google.android.gms.location.LocationSettingsRequest;
import com.google.android.gms.location.zzag;

/* loaded from: classes.dex */
public final class zzcfa extends zzeu implements zzcez {
    /* access modifiers changed from: package-private */
    public zzcfa(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.location.internal.IGoogleLocationManagerService");
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(long j, boolean z, PendingIntent pendingIntent) throws RemoteException {
        Parcel zzbe = zzbe();
        zzbe.writeLong(j);
        zzew.zza(zzbe, true);
        zzew.zza(zzbe, pendingIntent);
        zzb(5, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(zzcdz zzcdz) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzcdz);
        zzb(75, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(zzceu zzceu) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzceu);
        zzb(67, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(zzcfq zzcfq) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzcfq);
        zzb(59, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(GeofencingRequest geofencingRequest, PendingIntent pendingIntent, zzcex zzcex) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, geofencingRequest);
        zzew.zza(zzbe, pendingIntent);
        zzew.zza(zzbe, zzcex);
        zzb(57, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(LocationSettingsRequest locationSettingsRequest, zzcfb zzcfb, String str) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, locationSettingsRequest);
        zzew.zza(zzbe, zzcfb);
        zzbe.writeString(str);
        zzb(63, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zza(zzag zzag, zzcex zzcex) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, zzag);
        zzew.zza(zzbe, zzcex);
        zzb(74, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zzbj(boolean z) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, z);
        zzb(12, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zzc(PendingIntent pendingIntent) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, pendingIntent);
        zzb(6, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final void zzc(Location location) throws RemoteException {
        Parcel zzbe = zzbe();
        zzew.zza(zzbe, location);
        zzb(13, zzbe);
    }

    @Override // com.google.android.gms.internal.zzcez
    public final Location zzif(String str) throws RemoteException {
        Parcel zzbe = zzbe();
        zzbe.writeString(str);
        Parcel zza = zza(21, zzbe);
        Location location = (Location) zzew.zza(zza, Location.CREATOR);
        zza.recycle();
        return location;
    }

    @Override // com.google.android.gms.internal.zzcez
    public final LocationAvailability zzig(String str) throws RemoteException {
        Parcel zzbe = zzbe();
        zzbe.writeString(str);
        Parcel zza = zza(34, zzbe);
        LocationAvailability locationAvailability = (LocationAvailability) zzew.zza(zza, LocationAvailability.CREATOR);
        zza.recycle();
        return locationAvailability;
    }
}
