package com.google.android.gms.internal;

import android.graphics.drawable.Drawable;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzbfj extends Drawable.ConstantState {
    int mChangingConfigurations;
    int zzfyc;

    /* access modifiers changed from: package-private */
    public zzbfj(zzbfj zzbfj) {
        if (zzbfj != null) {
            this.mChangingConfigurations = zzbfj.mChangingConfigurations;
            this.zzfyc = zzbfj.zzfyc;
        }
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final int getChangingConfigurations() {
        return this.mChangingConfigurations;
    }

    @Override // android.graphics.drawable.Drawable.ConstantState
    public final Drawable newDrawable() {
        return new zzbff(this);
    }
}
