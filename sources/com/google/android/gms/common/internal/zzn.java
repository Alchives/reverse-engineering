package com.google.android.gms.common.internal;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.common.ConnectionResult;

/* loaded from: classes.dex */
public final class zzn extends zze {
    private /* synthetic */ zzd zzfza;
    private IBinder zzfze;

    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzn(zzd zzd, int i, IBinder iBinder, Bundle bundle) {
        super(zzd, i, bundle);
        this.zzfza = zzd;
        this.zzfze = iBinder;
    }

    @Override // com.google.android.gms.common.internal.zze
    protected final boolean zzakr() {
        try {
            String interfaceDescriptor = this.zzfze.getInterfaceDescriptor();
            if (!this.zzfza.zzhj().equals(interfaceDescriptor)) {
                String zzhj = this.zzfza.zzhj();
                Log.e("GmsClient", new StringBuilder(String.valueOf(zzhj).length() + 34 + String.valueOf(interfaceDescriptor).length()).append("service descriptor mismatch: ").append(zzhj).append(" vs. ").append(interfaceDescriptor).toString());
                return false;
            }
            IInterface zzd = this.zzfza.zzd(this.zzfze);
            if (zzd == null || (!(this.zzfza.zza(2, 4, (int) zzd)) && !(this.zzfza.zza(3, 4, (int) zzd)))) {
                return false;
            }
            this.zzfza.zzfyv = null;
            Bundle zzafi = this.zzfza.zzafi();
            if (this.zzfza.zzfyr == null) {
                return true;
            }
            this.zzfza.zzfyr.onConnected(zzafi);
            return true;
        } catch (RemoteException unused) {
            Log.w("GmsClient", "service probably died");
            return false;
        }
    }

    @Override // com.google.android.gms.common.internal.zze
    protected final void zzj(ConnectionResult connectionResult) {
        if (this.zzfza.zzfys != null) {
            this.zzfza.zzfys.onConnectionFailed(connectionResult);
        }
        this.zzfza.onConnectionFailed(connectionResult);
    }
}
