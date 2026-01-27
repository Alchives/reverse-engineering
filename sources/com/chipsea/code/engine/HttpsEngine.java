package com.chipsea.code.engine;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import com.bumptech.glide.load.Key;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.mode.HeadInfo;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import javax.net.ssl.HttpsURLConnection;

/* loaded from: classes.dex */
public class HttpsEngine {
    private static final int CONNECT_TIMEOUT = 30000;
    private static final String CONTENT_TYPE_FORM_DATA = "multipart/form-data";
    public static final String CONTENT_TYPE_JSON = "application/json";
    private static final String CRLF = "\r\n";
    private static final int READ_TIMEOUT = 30000;
    private static final String TAG = "HttpsEngine";
    public static final String WEB_IP = "https://api.chips-cloud.com/v3";
    private static HeadInfo headInfo;
    private static HttpsEngine instance;
    private PrefsUtil mPrefsUtil;
    private int responseCode;

    public static String getServiceEnveriment() {
        return "";
    }

    public static int getServiceEnverimentFlag() {
        return 0;
    }

    public static HttpsEngine getInstance() {
        if (instance == null) {
            instance = new HttpsEngine();
        }
        return instance;
    }

    public HttpsEngine iniHead(Context context) {
        HeadInfo headInfo2 = PrefsUtil.getInstance(context).getHeadInfo();
        headInfo = headInfo2;
        try {
            headInfo2.setUser_agent(PrefsUtil.getInstance(context).getUser_agent());
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.mPrefsUtil = PrefsUtil.getInstance(context);
        return instance;
    }

    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:24:0x012b */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:25:0x012d */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:26:0x012f */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:79:0x019c */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [com.chipsea.code.engine.HttpsEngine] */
    /* JADX WARN: Type inference failed for: r8v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r9v1, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r9v3, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v5, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r9v4 */
    /* JADX WARN: Type inference failed for: r8v6 */
    /* JADX WARN: Type inference failed for: r8v7 */
    /* JADX WARN: Type inference failed for: r9v5 */
    /* JADX WARN: Type inference failed for: r9v6, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v8, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r9v7 */
    /* JADX WARN: Type inference failed for: r8v9 */
    /* JADX WARN: Type inference failed for: r8v10 */
    /* JADX WARN: Type inference failed for: r9v8 */
    /* JADX WARN: Type inference failed for: r9v9, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v11, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r9v10 */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r9v11 */
    /* JADX WARN: Type inference failed for: r9v12 */
    /* JADX WARN: Type inference failed for: r8v17, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r9v13 */
    /* JADX WARN: Type inference failed for: r9v14 */
    /* JADX WARN: Type inference failed for: r9v15 */
    /* JADX WARN: Type inference failed for: r9v16 */
    /* JADX WARN: Type inference failed for: r9v17 */
    /* JADX WARN: Type inference failed for: r9v18 */
    /* JADX WARN: Type inference failed for: r9v19 */
    /* JADX WARN: Type inference failed for: r9v33, types: [java.io.FileInputStream, java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r8v19 */
    /* JADX WARN: Type inference failed for: r8v20 */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r9v34 */
    /* JADX WARNING: Removed duplicated region for block: B:50:0x0159 A[Catch: IOException -> 0x018b, TRY_ENTER, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:52:0x015e A[Catch: IOException -> 0x018b, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:54:0x0163 A[Catch: IOException -> 0x018b, TRY_LEAVE, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:60:0x0170 A[Catch: IOException -> 0x018b, TRY_ENTER, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:62:0x0175 A[Catch: IOException -> 0x018b, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:64:0x017a A[Catch: IOException -> 0x018b, TRY_LEAVE, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:70:0x0187 A[Catch: IOException -> 0x018b, TRY_ENTER, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:74:0x018f A[Catch: IOException -> 0x018b, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:76:0x0194 A[Catch: IOException -> 0x018b, TRY_LEAVE, TryCatch #8 {IOException -> 0x018b, blocks: (B:21:0x011e, B:23:0x0126, B:50:0x0159, B:52:0x015e, B:54:0x0163, B:60:0x0170, B:62:0x0175, B:64:0x017a, B:70:0x0187, B:74:0x018f, B:76:0x0194), top: B:93:0x0000 }] */
    /* JADX WARNING: Removed duplicated region for block: B:86:0x01a8 A[Catch: IOException -> 0x01a4, TryCatch #12 {IOException -> 0x01a4, blocks: (B:82:0x01a0, B:86:0x01a8, B:88:0x01ad), top: B:94:0x01a0 }] */
    /* JADX WARNING: Removed duplicated region for block: B:88:0x01ad A[Catch: IOException -> 0x01a4, TRY_LEAVE, TryCatch #12 {IOException -> 0x01a4, blocks: (B:82:0x01a0, B:86:0x01a8, B:88:0x01ad), top: B:94:0x01a0 }] */
    /* JADX WARNING: Removed duplicated region for block: B:94:0x01a0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARNING: Unknown variable types count: 2 */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public com.chipsea.mode.json.JsonCommonInfo formHandle(java.lang.String r8, java.lang.String r9, java.io.File r10, java.lang.String r11) {
        /*
        // Method dump skipped, instructions count: 437
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.engine.HttpsEngine.formHandle(java.lang.String, java.lang.String, java.io.File, java.lang.String):com.chipsea.mode.json.JsonCommonInfo");
    }

    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:25:0x00c1 */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:26:0x00c3 */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:27:0x00c5 */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:28:0x00c7 */
    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:29:0x00c9 */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [com.chipsea.code.engine.HttpsEngine] */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v1, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r7v2, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v4, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v8, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r7v9 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v11, types: [javax.net.ssl.HttpsURLConnection] */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARNING: Unknown variable types count: 1 */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public com.chipsea.mode.json.JsonCommonInfo postHandle(java.lang.String r5, java.util.Map<java.lang.String, java.lang.Object> r6, java.lang.String r7) {
        /*
        // Method dump skipped, instructions count: 314
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.engine.HttpsEngine.postHandle(java.lang.String, java.util.Map, java.lang.String):com.chipsea.mode.json.JsonCommonInfo");
    }

    /* JADX DEBUG: Failed to insert an additional move for type inference into block B:20:0x006f */
    /* JADX DEBUG: Multi-variable search result rejected for r0v0, resolved type: javax.net.ssl.HttpsURLConnection */
    /* JADX DEBUG: Multi-variable search result rejected for r0v1, resolved type: javax.net.ssl.HttpsURLConnection */
    /* JADX DEBUG: Multi-variable search result rejected for r0v2, resolved type: javax.net.ssl.HttpsURLConnection */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARNING: Code restructure failed: missing block: B:15:0x0064, code lost:
        if (r6 != null) goto L_0x0090;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:39:0x008e, code lost:
        if (r6 == null) goto L_0x0093;
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public com.chipsea.mode.json.JsonCommonInfo getHandle(java.lang.String r5, java.lang.String r6) {
        /*
            r4 = this;
            r0 = 0
            java.lang.StringBuilder r1 = new java.lang.StringBuilder     // Catch: NoSuchAlgorithmException -> 0x0089, KeyManagementException -> 0x0081, IOException -> 0x0079, Exception -> 0x0071, all -> 0x006f
            r1.<init>()     // Catch: NoSuchAlgorithmException -> 0x0089, KeyManagementException -> 0x0081, IOException -> 0x0079, Exception -> 0x0071, all -> 0x006f
            java.lang.String r2 = "https://api.chips-cloud.com/v3"
            java.lang.StringBuilder r1 = r1.append(r2)     // Catch: NoSuchAlgorithmException -> 0x0089, KeyManagementException -> 0x0081, IOException -> 0x0079, Exception -> 0x0071, all -> 0x006f
            java.lang.StringBuilder r1 = r1.append(r5)     // Catch: NoSuchAlgorithmException -> 0x0089, KeyManagementException -> 0x0081, IOException -> 0x0079, Exception -> 0x0071, all -> 0x006f
            java.lang.String r1 = r1.toString()     // Catch: NoSuchAlgorithmException -> 0x0089, KeyManagementException -> 0x0081, IOException -> 0x0079, Exception -> 0x0071, all -> 0x006f
            javax.net.ssl.HttpsURLConnection r6 = r4.getHttpsConnection(r1, r6)     // Catch: NoSuchAlgorithmException -> 0x0089, KeyManagementException -> 0x0081, IOException -> 0x0079, Exception -> 0x0071, all -> 0x006f
            java.lang.String r1 = com.chipsea.code.engine.HttpsEngine.TAG     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            r2.<init>()     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.String r3 = "WEB_IP: https://api.chips-cloud.com/v3"
            java.lang.StringBuilder r2 = r2.append(r3)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.StringBuilder r5 = r2.append(r5)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.String r5 = r5.toString()     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            com.chipsea.code.util.LogUtil.i(r1, r5)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            if (r6 != 0) goto L_0x0038
            if (r6 == 0) goto L_0x0037
            r6.disconnect()
        L_0x0037:
            return r0
        L_0x0038:
            java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            r5.<init>()     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.String r2 = "ResponseCode: "
            java.lang.StringBuilder r5 = r5.append(r2)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            int r2 = r6.getResponseCode()     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.StringBuilder r5 = r5.append(r2)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            java.lang.String r5 = r5.toString()     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            com.chipsea.code.util.LogUtil.i(r1, r5)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            int r5 = r6.getResponseCode()     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            r1 = 200(0xc8, float:2.8E-43)
            if (r5 != r1) goto L_0x0064
            com.chipsea.mode.json.JsonCommonInfo r5 = r4.onInputStream(r6)     // Catch: NoSuchAlgorithmException -> 0x006d, KeyManagementException -> 0x006b, IOException -> 0x0069, Exception -> 0x0067, all -> 0x0094
            if (r6 == 0) goto L_0x0063
            r6.disconnect()
        L_0x0063:
            return r5
        L_0x0064:
            if (r6 == 0) goto L_0x0093
            goto L_0x0090
        L_0x0067:
            r5 = move-exception
            goto L_0x0073
        L_0x0069:
            r5 = move-exception
            goto L_0x007b
        L_0x006b:
            r5 = move-exception
            goto L_0x0083
        L_0x006d:
            r5 = move-exception
            goto L_0x008b
        L_0x006f:
            r5 = move-exception
            goto L_0x0096
        L_0x0071:
            r5 = move-exception
            r6 = r0
        L_0x0073:
            r5.printStackTrace()     // Catch: all -> 0x0094
            if (r6 == 0) goto L_0x0093
            goto L_0x0090
        L_0x0079:
            r5 = move-exception
            r6 = r0
        L_0x007b:
            r5.printStackTrace()     // Catch: all -> 0x0094
            if (r6 == 0) goto L_0x0093
            goto L_0x0090
        L_0x0081:
            r5 = move-exception
            r6 = r0
        L_0x0083:
            r5.printStackTrace()     // Catch: all -> 0x0094
            if (r6 == 0) goto L_0x0093
            goto L_0x0090
        L_0x0089:
            r5 = move-exception
            r6 = r0
        L_0x008b:
            r5.printStackTrace()     // Catch: all -> 0x0094
            if (r6 == 0) goto L_0x0093
        L_0x0090:
            r6.disconnect()
        L_0x0093:
            return r0
        L_0x0094:
            r5 = move-exception
            r0 = r6
        L_0x0096:
            if (r0 == 0) goto L_0x009b
            r0.disconnect()
        L_0x009b:
            throw r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.engine.HttpsEngine.getHandle(java.lang.String, java.lang.String):com.chipsea.mode.json.JsonCommonInfo");
    }

    public Bitmap getBitmap(String str, boolean z) {
        Bitmap bitmap;
        LogUtil.i(TAG, "GetHttpBitmap URL: https://api.chips-cloud.com/v3" + str);
        try {
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(WEB_IP + str).openConnection();
            httpsURLConnection.setConnectTimeout(6000);
            httpsURLConnection.setDoInput(true);
            httpsURLConnection.setUseCaches(false);
            this.responseCode = httpsURLConnection.getResponseCode();
            InputStream inputStream = httpsURLConnection.getInputStream();
            if (z) {
                BitmapFactory.Options options = new BitmapFactory.Options();
                options.inSampleSize = getScare(WEB_IP + str);
                options.inPreferredConfig = Bitmap.Config.RGB_565;
                options.inJustDecodeBounds = false;
                bitmap = BitmapFactory.decodeStream(inputStream, null, options);
            } else {
                bitmap = BitmapFactory.decodeStream(inputStream);
            }
            inputStream.close();
            return bitmap;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public int getResponseCode() {
        return this.responseCode;
    }

    private static int getScare(String str) {
        try {
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(str).openConnection();
            httpsURLConnection.setConnectTimeout(6000);
            httpsURLConnection.setDoInput(true);
            httpsURLConnection.setUseCaches(false);
            InputStream inputStream = httpsURLConnection.getInputStream();
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inJustDecodeBounds = true;
            BitmapFactory.decodeStream(inputStream, null, options);
            int i = options.outWidth / 480;
            int i2 = options.outHeight / 800;
            return i > i2 ? i : i2;
        } catch (IOException e) {
            e.printStackTrace();
            return 0;
        }
    }

    /* JADX WARNING: Removed duplicated region for block: B:52:0x0115 A[Catch: IOException -> 0x0111, TRY_LEAVE, TryCatch #1 {IOException -> 0x0111, blocks: (B:48:0x010d, B:52:0x0115), top: B:57:0x010d }] */
    /* JADX WARNING: Removed duplicated region for block: B:57:0x010d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    private com.chipsea.mode.json.JsonCommonInfo onInputStream(javax.net.ssl.HttpsURLConnection r9) {
        /*
        // Method dump skipped, instructions count: 285
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.code.engine.HttpsEngine.onInputStream(javax.net.ssl.HttpsURLConnection):com.chipsea.mode.json.JsonCommonInfo");
    }

    private HttpsURLConnection getHttpsConnection(String str, String str2) throws IOException, KeyManagementException, NoSuchAlgorithmException {
        String str3 = TAG;
        LogUtil.i(str3, "Url: " + str);
        LogUtil.i(str3, new StringBuilder().append("HeadInfo: ").append(headInfo).toString() == null ? "null" : headInfo.toString());
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(str).openConnection();
        httpsURLConnection.setRequestProperty("Accept-Encoding", "gzip");
        httpsURLConnection.setRequestProperty("Charset", Key.STRING_CHARSET_NAME);
        httpsURLConnection.setRequestProperty("Connection", "keep-alive");
        httpsURLConnection.setRequestProperty("cs-app-id", "ebcad75de0d42a844d98a755644e30");
        HeadInfo headInfo2 = headInfo;
        if (headInfo2 != null) {
            if (headInfo2.getToken() != null) {
                httpsURLConnection.setRequestProperty("cs-token", headInfo.getToken());
            }
            if (headInfo.getToken_expirytime() != null) {
                httpsURLConnection.setRequestProperty("cs-token-expirytime", headInfo.getToken_expirytime());
            }
            if (headInfo.getDevice_id() != null) {
                httpsURLConnection.setRequestProperty("cs-device-id", headInfo.getDevice_id());
            }
            if (headInfo.getUser_agent() != null) {
                httpsURLConnection.setRequestProperty("user-agent", headInfo.getUser_agent());
            }
        }
        httpsURLConnection.setConnectTimeout(30000);
        httpsURLConnection.setReadTimeout(30000);
        httpsURLConnection.setRequestMethod(str2);
        httpsURLConnection.setDoInput(true);
        httpsURLConnection.setUseCaches(false);
        return httpsURLConnection;
    }
}
