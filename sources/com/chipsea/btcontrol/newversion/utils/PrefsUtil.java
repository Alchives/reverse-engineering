package com.chipsea.btcontrol.newversion.utils;

import android.content.Context;
import android.content.SharedPreferences;
import com.bumptech.glide.load.Key;
import com.chipsea.btlib.model.DataType;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* loaded from: classes.dex */
public class PrefsUtil {
    public static final String SP_NAME = "chipsea";
    public static final String TAG = "PrefsUtil";
    private static PrefsUtil prefsUtil;
    private static SharedPreferences.Editor sp_edit;
    private static SharedPreferences sprefer;

    public PrefsUtil(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("chipsea", 0);
        sprefer = sharedPreferences;
        sp_edit = sharedPreferences.edit();
    }

    public static PrefsUtil newInstance(Context context) {
        if (prefsUtil == null) {
            synchronized (PrefsUtil.class) {
                if (prefsUtil == null) {
                    prefsUtil = new PrefsUtil(context);
                }
            }
        }
        return prefsUtil;
    }

    public int getValue(String str, int i) {
        SharedPreferences sharedPreferences = sprefer;
        return sharedPreferences != null ? sharedPreferences.getInt(str, i) : i;
    }

    public String getValue(String str, String str2) {
        SharedPreferences sharedPreferences = sprefer;
        return sharedPreferences != null ? sharedPreferences.getString(str, str2) : str2;
    }

    public long getValue(String str, long j) {
        SharedPreferences sharedPreferences = sprefer;
        return sharedPreferences != null ? sharedPreferences.getLong(str, j) : j;
    }

    public float getValue(String str, float f) {
        SharedPreferences sharedPreferences = sprefer;
        return sharedPreferences != null ? sharedPreferences.getFloat(str, f) : f;
    }

    public boolean getValue(String str, boolean z) {
        SharedPreferences sharedPreferences = sprefer;
        return sharedPreferences != null ? sharedPreferences.getBoolean(str, z) : z;
    }

    public void setValue(String str, int i) {
        SharedPreferences.Editor editor = sp_edit;
        if (editor != null) {
            editor.putInt(str, i);
            sp_edit.commit();
        }
    }

    public void setValue(String str, String str2) {
        SharedPreferences.Editor editor = sp_edit;
        if (editor != null) {
            editor.putString(str, str2);
            sp_edit.commit();
        }
    }

    public void setValue(String str, long j) {
        SharedPreferences.Editor editor = sp_edit;
        if (editor != null) {
            editor.putLong(str, j);
            sp_edit.commit();
        }
    }

    public void setValue(String str, float f) {
        SharedPreferences.Editor editor = sp_edit;
        if (editor != null) {
            editor.putFloat(str, f);
            sp_edit.commit();
        }
    }

    public void setValue(String str, boolean z) {
        SharedPreferences.Editor editor = sp_edit;
        if (editor != null) {
            editor.putBoolean(str, z);
            sp_edit.commit();
        }
    }

    public static String getVersionName(Context context) throws Exception {
        return context.getPackageManager().getPackageInfo("com.leaone.btcontrol.en", 0).versionName;
    }

    public static String md5(String str) {
        try {
            byte[] digest = MessageDigest.getInstance("MD5").digest(str.getBytes(Key.STRING_CHARSET_NAME));
            StringBuilder sb = new StringBuilder(digest.length * 2);
            for (byte b : digest) {
                int i = b & DataType.EXTEND;
                if (i < 16) {
                    sb.append("0");
                }
                sb.append(Integer.toHexString(i));
            }
            return sb.toString();
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException("Huh, UTF-8 should be supported?", e);
        } catch (NoSuchAlgorithmException e2) {
            throw new RuntimeException("Huh, MD5 should be supported?", e2);
        }
    }
}
