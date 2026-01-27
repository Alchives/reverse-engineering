package com.google.android.gms.auth.api.credentials;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.zzbq;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;

/* loaded from: classes.dex */
public final class IdToken extends zzbfm implements ReflectedParcelable {
    public static final Parcelable.Creator<IdToken> CREATOR = new zzi();
    private final String zzeem;
    private final String zzefs;

    public IdToken(String str, String str2) {
        zzbq.checkArgument(!TextUtils.isEmpty(str), "account type string cannot be null or empty");
        zzbq.checkArgument(!TextUtils.isEmpty(str2), "id token string cannot be null or empty");
        this.zzeem = str;
        this.zzefs = str2;
    }

    public final String getAccountType() {
        return this.zzeem;
    }

    public final String getIdToken() {
        return this.zzefs;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, getAccountType(), false);
        zzbfp.zza(parcel, 2, getIdToken(), false);
        zzbfp.zzai(parcel, zze);
    }
}
