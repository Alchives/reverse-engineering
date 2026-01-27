package com.google.android.gms.internal;

/* access modifiers changed from: package-private */
/* loaded from: classes.dex */
public final class zzfiv extends IllegalArgumentException {
    /* access modifiers changed from: package-private */
    public zzfiv(int i, int i2) {
        super(new StringBuilder(54).append("Unpaired surrogate at index ").append(i).append(" of ").append(i2).toString());
    }
}
