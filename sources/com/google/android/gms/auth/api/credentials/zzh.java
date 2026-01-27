package com.google.android.gms.auth.api.credentials;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.gms.internal.zzbfn;

/* loaded from: classes.dex */
public final class zzh implements Parcelable.Creator<HintRequest> {
    /* Return type fixed from 'java.lang.Object' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ HintRequest createFromParcel(Parcel parcel) {
        int zzd = zzbfn.zzd(parcel);
        CredentialPickerConfig credentialPickerConfig = null;
        String[] strArr = null;
        String str = null;
        String str2 = null;
        int i = 0;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        while (parcel.dataPosition() < zzd) {
            int readInt = parcel.readInt();
            int i2 = 65535 & readInt;
            if (i2 != 1000) {
                switch (i2) {
                    case 1:
                        credentialPickerConfig = (CredentialPickerConfig) zzbfn.zza(parcel, readInt, CredentialPickerConfig.CREATOR);
                        continue;
                    case 2:
                        z = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 3:
                        z2 = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 4:
                        strArr = zzbfn.zzaa(parcel, readInt);
                        continue;
                    case 5:
                        z3 = zzbfn.zzc(parcel, readInt);
                        continue;
                    case 6:
                        str = zzbfn.zzq(parcel, readInt);
                        continue;
                    case 7:
                        str2 = zzbfn.zzq(parcel, readInt);
                        continue;
                    default:
                        zzbfn.zzb(parcel, readInt);
                        continue;
                }
            } else {
                i = zzbfn.zzg(parcel, readInt);
            }
        }
        zzbfn.zzaf(parcel, zzd);
        return new HintRequest(i, credentialPickerConfig, z, z2, strArr, z3, str, str2);
    }

    /* Return type fixed from 'java.lang.Object[]' to match base method */
    @Override // android.os.Parcelable.Creator
    public final /* synthetic */ HintRequest[] newArray(int i) {
        return new HintRequest[i];
    }
}
