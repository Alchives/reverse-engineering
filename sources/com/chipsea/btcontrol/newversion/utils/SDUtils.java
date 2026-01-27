package com.chipsea.btcontrol.newversion.utils;

import android.os.Environment;
import android.os.StatFs;
import java.io.File;

/* loaded from: classes.dex */
public class SDUtils {
    private SDUtils() {
        throw new UnsupportedOperationException("cannot be instantiated");
    }

    public static boolean isSDCardEnable() {
        return Environment.getExternalStorageState().equals("mounted");
    }

    public static String SDCardPath() {
        return Environment.getExternalStorageDirectory().getPath();
    }

    public static String getSDCardPath() {
        return Environment.getExternalStorageDirectory().getAbsolutePath() + File.separator;
    }

    public static long getSDCardAllSize() {
        if (!isSDCardEnable()) {
            return 0;
        }
        StatFs statFs = new StatFs(getSDCardPath());
        return ((long) statFs.getAvailableBlocks()) * (((long) statFs.getAvailableBlocks()) - 4);
    }

    public static boolean isFolderExists(String str) {
        File file = new File(str);
        if (file.exists() || file.mkdir()) {
            return true;
        }
        return false;
    }

    public static long getFreeBytes(String str) {
        String str2;
        if (str.startsWith(getSDCardPath())) {
            str2 = getSDCardPath();
        } else {
            str2 = Environment.getDataDirectory().getAbsolutePath();
        }
        StatFs statFs = new StatFs(str2);
        return ((long) statFs.getBlockSize()) * (((long) statFs.getAvailableBlocks()) - 4);
    }

    public static String getRootDirectoryPath() {
        return Environment.getRootDirectory().getAbsolutePath();
    }

    public static String getIntoPath() {
        return Environment.getRootDirectory().getPath();
    }

    public static void deleteAllFiles(File file) {
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                if (file2.isDirectory()) {
                    deleteAllFiles(file2);
                    try {
                        file2.delete();
                    } catch (Exception unused) {
                    }
                } else if (file2.exists()) {
                    deleteAllFiles(file2);
                    file2.delete();
                }
            }
        }
    }
}
