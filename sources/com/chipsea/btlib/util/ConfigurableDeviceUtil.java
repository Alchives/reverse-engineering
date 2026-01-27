package com.chipsea.btlib.util;

import android.os.Build;
import com.chipsea.btlib.util.CsBtUtil_v11;

/* loaded from: classes.dex */
public class ConfigurableDeviceUtil {
    private static final CsBtUtil_v11.CONNECT_MODE CONNECT_MODE = CsBtUtil_v11.CONNECT_MODE.Alway_Conn;
    private static final String TAG = "CsBtUtil_v11";

    public static boolean IsContinuousScann(boolean z) {
        if (z) {
            if (Build.BRAND.toLowerCase().equals("samsung")) {
                if (Build.MODEL.contains("SM-G9300") || Build.MODEL.contains("SM-G9008") || Build.VERSION.SDK_INT > 23) {
                    return false;
                }
            } else if (Build.BRAND.toLowerCase().equals("yanbochuang")) {
                if (Build.MODEL.equalsIgnoreCase("A106")) {
                    return false;
                }
            } else if (Build.VERSION.SDK_INT > 23) {
                return false;
            }
        }
        return true;
    }

    public static CsBtUtil_v11.CONNECT_MODE getConnectMode() {
        CsBtUtil_v11.CONNECT_MODE connect_mode = CsBtUtil_v11.CONNECT_MODE.FSAC;
        return (!Build.BRAND.toLowerCase().equals("xiaomi") || !Build.DEVICE.startsWith("HM")) ? connect_mode : CsBtUtil_v11.CONNECT_MODE.Alway_Conn;
    }
}
