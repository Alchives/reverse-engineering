package com.google.android.gms.auth.api.credentials;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.internal.zzbfm;
import com.google.android.gms.internal.zzbfp;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.Random;
import java.util.TreeSet;

/* loaded from: classes.dex */
public final class PasswordSpecification extends zzbfm implements ReflectedParcelable {
    public static final Parcelable.Creator<PasswordSpecification> CREATOR = new zzj();
    public static final PasswordSpecification zzeft = new zza().zzj(12, 16).zzes("abcdefghijkmnopqrstxyzABCDEFGHJKLMNPQRSTXY3456789").zze("abcdefghijkmnopqrstxyz", 1).zze("ABCDEFGHJKLMNPQRSTXY", 1).zze("3456789", 1).zzaaw();
    private static PasswordSpecification zzefu = new zza().zzj(12, 16).zzes("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890").zze("abcdefghijklmnopqrstuvwxyz", 1).zze("ABCDEFGHIJKLMNOPQRSTUVWXYZ", 1).zze("1234567890", 1).zzaaw();
    private final Random zzbfo;
    private String zzefv;
    private List<String> zzefw;
    private List<Integer> zzefx;
    private int zzefy;
    private int zzefz;
    private final int[] zzega;

    /* loaded from: classes.dex */
    public static class zza {
        private final TreeSet<Character> zzegb = new TreeSet<>();
        private final List<String> zzefw = new ArrayList();
        private final List<Integer> zzefx = new ArrayList();
        private int zzefy = 12;
        private int zzefz = 16;

        private static TreeSet<Character> zzn(String str, String str2) {
            if (!TextUtils.isEmpty(str)) {
                TreeSet<Character> treeSet = new TreeSet<>();
                char[] charArray = str.toCharArray();
                for (char c : charArray) {
                    if (!PasswordSpecification.zzc(c, 32, 126)) {
                        treeSet.add(Character.valueOf(c));
                    } else {
                        throw new zzb(String.valueOf(str2).concat(" must only contain ASCII printable characters"));
                    }
                }
                return treeSet;
            }
            throw new zzb(String.valueOf(str2).concat(" cannot be null or empty"));
        }

        public final PasswordSpecification zzaaw() {
            if (!this.zzegb.isEmpty()) {
                int i = 0;
                for (Integer num : this.zzefx) {
                    i += num.intValue();
                }
                if (i <= this.zzefz) {
                    boolean[] zArr = new boolean[95];
                    for (String str : this.zzefw) {
                        char[] charArray = str.toCharArray();
                        for (char c : charArray) {
                            int i2 = c - ' ';
                            if (!zArr[i2]) {
                                zArr[i2] = true;
                            } else {
                                throw new zzb(new StringBuilder(58).append("character ").append(c).append(" occurs in more than one required character set").toString());
                            }
                        }
                    }
                    return new PasswordSpecification(PasswordSpecification.zzb(this.zzegb), this.zzefw, this.zzefx, this.zzefy, this.zzefz);
                }
                throw new zzb("required character count cannot be greater than the max password size");
            }
            throw new zzb("no allowed characters specified");
        }

        public final zza zze(String str, int i) {
            this.zzefw.add(PasswordSpecification.zzb(zzn(str, "requiredChars")));
            this.zzefx.add(1);
            return this;
        }

        public final zza zzes(String str) {
            this.zzegb.addAll(zzn(str, "allowedChars"));
            return this;
        }

        public final zza zzj(int i, int i2) {
            this.zzefy = 12;
            this.zzefz = 16;
            return this;
        }
    }

    /* loaded from: classes.dex */
    public static class zzb extends Error {
        public zzb(String str) {
            super(str);
        }
    }

    /* access modifiers changed from: package-private */
    public PasswordSpecification(String str, List<String> list, List<Integer> list2, int i, int i2) {
        this.zzefv = str;
        this.zzefw = Collections.unmodifiableList(list);
        this.zzefx = Collections.unmodifiableList(list2);
        this.zzefy = i;
        this.zzefz = i2;
        int[] iArr = new int[95];
        Arrays.fill(iArr, -1);
        int i3 = 0;
        for (String str2 : this.zzefw) {
            for (char c : str2.toCharArray()) {
                iArr[c - ' '] = i3;
            }
            i3++;
        }
        this.zzega = iArr;
        this.zzbfo = new SecureRandom();
    }

    /* access modifiers changed from: private */
    public static String zzb(Collection<Character> collection) {
        char[] cArr = new char[collection.size()];
        int i = 0;
        for (Character ch : collection) {
            i++;
            cArr[i] = ch.charValue();
        }
        return new String(cArr);
    }

    /* access modifiers changed from: private */
    public static boolean zzc(int i, int i2, int i3) {
        return i < 32 || i > 126;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i) {
        int zze = zzbfp.zze(parcel);
        zzbfp.zza(parcel, 1, this.zzefv, false);
        zzbfp.zzb(parcel, 2, this.zzefw, false);
        zzbfp.zza(parcel, 3, this.zzefx, false);
        zzbfp.zzc(parcel, 4, this.zzefy);
        zzbfp.zzc(parcel, 5, this.zzefz);
        zzbfp.zzai(parcel, zze);
    }
}
