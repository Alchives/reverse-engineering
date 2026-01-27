package com.google.android.gms.common.api.internal;

import com.google.android.gms.common.api.Api;
import java.util.ArrayList;

/* loaded from: classes.dex */
final class zzau extends zzay {
    private /* synthetic */ zzao zzfrl;
    private final ArrayList<Api.zze> zzfrr;

    /* JADX INFO: 'super' call moved to the top of the method (can break code semantics) */
    public zzau(zzao zzao, ArrayList<Api.zze> arrayList) {
        super(zzao, null);
        this.zzfrl = zzao;
        this.zzfrr = arrayList;
    }

    @Override // com.google.android.gms.common.api.internal.zzay
    public final void zzaib() {
        zzao.zzd(this.zzfrl).zzfpi.zzfsc = zzao.zzg(this.zzfrl);
        ArrayList<Api.zze> arrayList = this.zzfrr;
        int size = arrayList.size();
        int i = 0;
        while (i < size) {
            Api.zze zze = arrayList.get(i);
            i++;
            zze.zza(zzao.zzh(this.zzfrl), zzao.zzd(this.zzfrl).zzfpi.zzfsc);
        }
    }
}
