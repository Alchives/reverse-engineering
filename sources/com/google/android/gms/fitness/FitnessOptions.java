package com.google.android.gms.fitness;

import android.os.Bundle;
import com.google.android.gms.auth.api.signin.GoogleSignInAccount;
import com.google.android.gms.auth.api.signin.GoogleSignInOptionsExtension;
import com.google.android.gms.common.api.Api;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.zzbg;
import com.google.android.gms.fitness.data.DataType;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class FitnessOptions implements GoogleSignInOptionsExtension, Api.ApiOptions.HasGoogleSignInAccountOptions {
    public static final int ACCESS_READ = 0;
    public static final int ACCESS_WRITE = 1;
    private final Map<Integer, List<DataType>> zzgzc;
    private final Set<Scope> zzgzd;
    private final GoogleSignInAccount zzgze;

    /* loaded from: classes.dex */
    public static final class Builder {
        private final Map<Integer, List<DataType>> map;
        private GoogleSignInAccount zzgze;

        private Builder() {
            this.map = new HashMap();
        }

        /* access modifiers changed from: private */
        public final Builder zzc(GoogleSignInAccount googleSignInAccount) {
            this.zzgze = googleSignInAccount;
            return this;
        }

        public final Builder addDataType(DataType dataType) {
            return addDataType(dataType, 0);
        }

        public final Builder addDataType(DataType dataType, int i) {
            if (i == 0 || i == 1) {
                List<DataType> list = this.map.get(Integer.valueOf(i));
                if (list == null) {
                    list = new ArrayList<>();
                    this.map.put(Integer.valueOf(i), list);
                }
                list.add(dataType);
                return this;
            }
            throw new IllegalArgumentException("vallie access types are FitnessOptions.ACCESS_READ or FitnessOptions,ACCESS_WRITE");
        }

        public final FitnessOptions build() {
            return new FitnessOptions(this.map, this.zzgze);
        }
    }

    private FitnessOptions(Map<Integer, List<DataType>> map, GoogleSignInAccount googleSignInAccount) {
        Scope scope;
        this.zzgzc = map;
        this.zzgze = googleSignInAccount;
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<Integer, List<DataType>> entry : map.entrySet()) {
            for (DataType dataType : entry.getValue()) {
                if (entry.getKey().intValue() != 0 || dataType.zzaqn() == null) {
                    scope = (entry.getKey().intValue() == 1 && dataType.zzaqo() != null) ? new Scope(dataType.zzaqo()) : scope;
                } else {
                    new Scope(dataType.zzaqn());
                }
                arrayList.add(scope);
            }
        }
        this.zzgzd = zzh.zzi(arrayList);
    }

    public static Builder builder() {
        return new Builder();
    }

    public static Builder zzb(GoogleSignInAccount googleSignInAccount) {
        return googleSignInAccount != null ? new Builder().zzc(googleSignInAccount) : new Builder();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            FitnessOptions fitnessOptions = (FitnessOptions) obj;
            if (zzbg.equal(this.zzgzc, fitnessOptions.zzgzc) && zzbg.equal(this.zzgze, fitnessOptions.zzgze)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.google.android.gms.auth.api.signin.GoogleSignInOptionsExtension
    public int getExtensionType() {
        return 3;
    }

    @Override // com.google.android.gms.common.api.Api.ApiOptions.HasGoogleSignInAccountOptions
    public GoogleSignInAccount getGoogleSignInAccount() {
        return this.zzgze;
    }

    @Override // com.google.android.gms.auth.api.signin.GoogleSignInOptionsExtension
    public List<Scope> getImpliedScopes() {
        return new ArrayList(this.zzgzd);
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{this.zzgzc, this.zzgze});
    }

    @Override // com.google.android.gms.auth.api.signin.GoogleSignInOptionsExtension
    public Bundle toBundle() {
        return new Bundle();
    }
}
