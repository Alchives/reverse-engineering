package com.google.android.gms.auth;

import android.os.IBinder;
import android.os.RemoteException;
import com.google.android.gms.internal.zzey;
import java.io.IOException;
import java.util.List;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzg implements zzj<List<AccountChangeEvent>> {
    private /* synthetic */ String zzecg;
    private /* synthetic */ int zzech;

    /* access modifiers changed from: package-private */
    public zzg(String str, int i) {
        this.zzecg = str;
        this.zzech = i;
    }

    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // com.google.android.gms.auth.zzj
    public final /* synthetic */ List<AccountChangeEvent> zzac(IBinder iBinder) throws RemoteException, IOException, GoogleAuthException {
        return ((AccountChangeEventsResponse) zzd.zzp(zzey.zza(iBinder).zza(new AccountChangeEventsRequest().setAccountName(this.zzecg).setEventIndex(this.zzech)))).getEvents();
    }
}
