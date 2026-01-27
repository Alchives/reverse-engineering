package com.google.android.gms.common.internal;

import android.content.Context;
import android.content.res.Resources;
import com.google.android.gms.R;

/* loaded from: classes.dex */
public final class zzca {
    private final Resources zzgbt;
    private final String zzgbu;

    public zzca(Context context) {
        zzbq.checkNotNull(context);
        Resources resources = context.getResources();
        this.zzgbt = resources;
        this.zzgbu = resources.getResourcePackageName(R.string.common_google_play_services_unknown_issue);
    }

    public final String getString(String str) {
        int identifier = this.zzgbt.getIdentifier(str, "string", this.zzgbu);
        if (identifier == 0) {
            return null;
        }
        return this.zzgbt.getString(identifier);
    }
}
