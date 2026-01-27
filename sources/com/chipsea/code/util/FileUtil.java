package com.chipsea.code.util;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.view.View;
import androidx.core.content.FileProvider;
import com.chipsea.code.MyAplication;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* loaded from: classes.dex */
public class FileUtil {
    public static final String CHIPSEA_ROOT_DIR = "/leaone/download/";
    public static final String PATH_PICTURE;
    public static final String PICTURE_TMP_IMAGE_NAME = "tmp_image.jpg";
    public static final String PICTURE_TMP_IMAGE_PATH;
    public static final String SCREENSHOT_IMAG_PATH;
    public static final String SHOT_SCREEN_IMAGE_NAME = "shotimage.png";
    private static final String TAG = "FileUtil";
    public static final int endDownloadMeg = 3;
    public static final int startDownloadMeg = 1;
    public static final int updateDownloadMeg = 2;
    public static Uri uri;
    public static final String CHIPSEA_ROOT = Environment.getExternalStorageDirectory() + "/chipsea/";
    public static final String CHIPSEA_ICON_DIR = "/leaone/icon/";
    public static final String PATH_ICON_PATH = Environment.getExternalStorageDirectory() + CHIPSEA_ICON_DIR;
    public static final String CHIPSEA_SHARE_DIR = "/leaone/share/";
    public static final String PATH_PHOTO_SHARE = getDiskDir(MyAplication.getContext(), Environment.DIRECTORY_PICTURES) + CHIPSEA_SHARE_DIR;
    public static final String CHIPSEA_LOG_DIR = "/leaone/log/";
    public static final String PATH_LOG = Environment.getExternalStorageDirectory() + CHIPSEA_LOG_DIR;

    static {
        String path = MyAplication.getContext().getExternalCacheDir().getPath();
        PATH_PICTURE = path;
        SCREENSHOT_IMAG_PATH = path + SHOT_SCREEN_IMAGE_NAME;
        PICTURE_TMP_IMAGE_PATH = path + "/" + PICTURE_TMP_IMAGE_NAME;
    }

    public static boolean checkSDCard() {
        return Environment.getExternalStorageState().equals("mounted");
    }

    public static boolean isFolderExists(String str) {
        File file = new File(str);
        if (file.exists() || file.mkdirs()) {
            return true;
        }
        return false;
    }

    public static String setMkdir(Context context) {
        String str;
        if (checkSDCard()) {
            str = Environment.getExternalStorageDirectory() + File.separator + "myfile";
        } else {
            str = context.getCacheDir().getAbsolutePath() + File.separator + "myfile";
        }
        File file = new File(str);
        if (!file.exists()) {
            LogUtil.e("file", "文件不存在  创建文件    " + file.mkdirs());
        } else {
            LogUtil.e("file", "文件存在");
        }
        return str;
    }

    public static String getFileName(String str) {
        try {
            return str.substring(str.lastIndexOf("/") + 1);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String getFileType(String str) {
        try {
            return str.substring(str.lastIndexOf(".") + 1);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static String createSDDir(String str) {
        if (!checkSDCard()) {
            return "";
        }
        File file = new File(Environment.getExternalStorageDirectory() + str);
        file.mkdirs();
        return file.getAbsolutePath();
    }

    public static boolean isFileExist(String str) {
        return new File(Environment.getExternalStorageDirectory().getAbsolutePath() + str).exists();
    }

    public static void closeInputStream(InputStream inputStream) {
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException e) {
                LogUtil.e("InputStream", "InputStream IOException " + e.getMessage());
            }
        }
    }

    public static void closeOutputStream(OutputStream outputStream) {
        if (outputStream != null) {
            try {
                outputStream.close();
            } catch (IOException e) {
                LogUtil.e("OutputStream", "OutputStream IOException " + e.getMessage());
            }
        }
    }

    public static void deleteDirAllFile(File file) {
        File[] listFiles;
        if (file.isFile()) {
            file.delete();
        } else if (file.isDirectory() && (listFiles = file.listFiles()) != null && listFiles.length != 0) {
            for (File file2 : listFiles) {
                deleteDirAllFile(file2);
            }
        }
    }

    public static String createIfNotExist(String str) {
        File file = new File(str);
        if (!file.exists()) {
            try {
                file.createNewFile();
            } catch (Exception e) {
                System.out.println(e.getMessage());
            }
        }
        return str;
    }

    public static boolean writeBytes(String str, byte[] bArr) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(str);
            fileOutputStream.write(bArr);
            fileOutputStream.close();
            return true;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return false;
        }
    }

    public static byte[] readBytes(String str) {
        try {
            FileInputStream fileInputStream = new FileInputStream(str);
            byte[] bArr = new byte[fileInputStream.available()];
            fileInputStream.read(bArr);
            fileInputStream.close();
            return bArr;
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return null;
        }
    }

    public static void writeString(String str, String str2, String str3) {
        try {
            writeBytes(str, str2.getBytes(str3));
        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }

    public static String readString(String str, String str2) {
        try {
            return new String(readBytes(str), str2);
        } catch (Exception e) {
            System.out.println(e.getMessage());
            return null;
        }
    }

    public static void startActionFile(Context context, File file, String str) throws ActivityNotFoundException {
        if (context != null) {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.addCategory("android.intent.category.DEFAULT");
            intent.setFlags(1);
            intent.setFlags(2);
            intent.setDataAndType(getUriForFile(context, file), str);
            if (!(context instanceof Activity)) {
                intent.addFlags(268435456);
            }
            context.startActivity(intent);
        }
    }

    public static void startActionCapture(Activity activity, File file, int i) {
        if (activity != null) {
            if (file.exists()) {
                file.delete();
            }
            try {
                file.createNewFile();
            } catch (IOException e) {
                e.printStackTrace();
            }
            if (Build.VERSION.SDK_INT >= 24) {
                uri = FileProvider.getUriForFile(activity, "com.leaone.btcontrol.en.fileprovider", file);
            } else {
                uri = Uri.fromFile(file);
            }
            Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
            intent.putExtra("output", uri);
            activity.startActivityForResult(intent, i);
        }
    }

    public static Uri getUriForFile(Context context, File file) {
        if (context == null || file == null) {
            throw null;
        } else if (Build.VERSION.SDK_INT >= 24) {
            return FileProvider.getUriForFile(context.getApplicationContext(), "com.leaone.btcontrol.en.fileprovider", file);
        } else {
            return Uri.fromFile(file);
        }
    }

    public static String getDiskDir(Context context, String str) {
        if ("mounted".equals(Environment.getExternalStorageState()) || !Environment.isExternalStorageRemovable()) {
            return context.getExternalFilesDir(str).getPath();
        }
        context.getFilesDir().getPath();
        return null;
    }

    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:39:0x005e */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:21:0x003c */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v3, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v6, types: [android.graphics.Bitmap] */
    /* JADX WARNING: Removed duplicated region for block: B:41:0x0062  */
    /* JADX WARNING: Removed duplicated region for block: B:54:0x0067 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public static java.lang.String savePuzzle(android.view.View r3, java.io.File r4, int r5) {
        /*
            r0 = 0
            android.graphics.Bitmap r3 = createBitmapByView(r3)     // Catch: FileNotFoundException -> 0x0048, all -> 0x0045
            java.io.FileOutputStream r1 = new java.io.FileOutputStream     // Catch: FileNotFoundException -> 0x0042, all -> 0x003e
            r1.<init>(r4)     // Catch: FileNotFoundException -> 0x0042, all -> 0x003e
            android.graphics.Bitmap$CompressFormat r2 = android.graphics.Bitmap.CompressFormat.JPEG     // Catch: FileNotFoundException -> 0x003c, all -> 0x005e
            r3.compress(r2, r5, r1)     // Catch: FileNotFoundException -> 0x003c, all -> 0x005e
            boolean r5 = r4.exists()     // Catch: FileNotFoundException -> 0x003c, all -> 0x005e
            if (r5 != 0) goto L_0x002a
            java.lang.String r4 = "FileUtil"
            java.lang.String r5 = "notifySystemGallery: the file do not exist."
            android.util.Log.e(r4, r5)     // Catch: FileNotFoundException -> 0x003c, all -> 0x005e
            if (r3 == 0) goto L_0x0021
            r3.recycle()
        L_0x0021:
            r1.close()     // Catch: IOException -> 0x0025
            goto L_0x0029
        L_0x0025:
            r3 = move-exception
            r3.printStackTrace()
        L_0x0029:
            return r0
        L_0x002a:
            java.lang.String r4 = r4.getPath()     // Catch: FileNotFoundException -> 0x003c, all -> 0x005e
            if (r3 == 0) goto L_0x0033
            r3.recycle()
        L_0x0033:
            r1.close()     // Catch: IOException -> 0x0037
            goto L_0x003b
        L_0x0037:
            r3 = move-exception
            r3.printStackTrace()
        L_0x003b:
            return r4
        L_0x003c:
            r4 = move-exception
            goto L_0x004b
        L_0x003e:
            r4 = move-exception
            r1 = r0
        L_0x0040:
            r0 = r3
            goto L_0x0060
        L_0x0042:
            r4 = move-exception
            r1 = r0
            goto L_0x004b
        L_0x0045:
            r4 = move-exception
            r1 = r0
            goto L_0x0060
        L_0x0048:
            r4 = move-exception
            r3 = r0
            r1 = r3
        L_0x004b:
            r4.printStackTrace()     // Catch: all -> 0x005e
            if (r3 == 0) goto L_0x0053
            r3.recycle()
        L_0x0053:
            if (r1 == 0) goto L_0x005d
            r1.close()     // Catch: IOException -> 0x0059
            goto L_0x005d
        L_0x0059:
            r3 = move-exception
            r3.printStackTrace()
        L_0x005d:
            return r0
        L_0x005e:
            r4 = move-exception
            goto L_0x0040
        L_0x0060:
            if (r0 == 0) goto L_0x0065
            r0.recycle()
        L_0x0065:
            if (r1 == 0) goto L_0x006f
            r1.close()     // Catch: IOException -> 0x006b
            goto L_0x006f
        L_0x006b:
            r3 = move-exception
            r3.printStackTrace()
        L_0x006f:
            throw r4
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.util.FileUtil.savePuzzle(android.view.View, java.io.File, int):java.lang.String");
    }

    private static Bitmap createBitmapByView(View view) {
        Bitmap createBitmap = Bitmap.createBitmap(view.getWidth(), view.getHeight(), Bitmap.Config.ARGB_8888);
        view.draw(new Canvas(createBitmap));
        return createBitmap;
    }
}
