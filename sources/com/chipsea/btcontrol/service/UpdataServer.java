package com.chipsea.btcontrol.service;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.widget.RemoteViews;
import com.chipsea.btcontrol.activity.MandatoryUpgradeActivity;
import com.chipsea.btcontrol.activity.setting.AboutOkOkActivity;
import com.chipsea.btcontrol.newversion.view.activity.NewMainActivity;
import com.chipsea.code.util.FileUtil;
import com.chipsea.code.util.LogUtil;
import com.chipsea.mode.json.JsonAppUpdateInfo;
import com.leaone.btcontrol.main.R;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.URL;
import javax.net.ssl.HttpsURLConnection;

/* loaded from: classes.dex */
public class UpdataServer extends Service {
    private static final int DOWNLOAD_COMPLETE = 0;
    private static final int DOWNLOAD_FAIL = 1;
    private static final int NOTIFICATION_FLAG = 1818;
    private JsonAppUpdateInfo appInfo;
    private Notification.Builder builder;
    private String url;
    private int titleId = 0;
    private File updateDir = null;
    private File updateFile = null;
    private NotificationManager updateNotificationManager = null;
    private Notification updateNotification = null;
    private Intent updateIntent = null;
    private PendingIntent updatePendingIntent = null;
    private Handler updateHandler = new Handler(new Handler.Callback() { // from class: com.chipsea.btcontrol.service.UpdataServer.1
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            int i = message.what;
            if (i == 0) {
                Uri fromFile = Uri.fromFile(UpdataServer.this.updateFile);
                Intent intent = new Intent("android.intent.action.VIEW");
                intent.setDataAndType(fromFile, "application/vnd.android.package-archive");
                if (Build.VERSION.SDK_INT >= 31) {
                    UpdataServer updataServer = UpdataServer.this;
                    updataServer.updatePendingIntent = PendingIntent.getActivity(updataServer, 0, intent, 67108864);
                } else {
                    UpdataServer updataServer2 = UpdataServer.this;
                    updataServer2.updatePendingIntent = PendingIntent.getActivity(updataServer2, 0, intent, 0);
                }
                Notification.Builder builder = UpdataServer.this.builder;
                UpdataServer updataServer3 = UpdataServer.this;
                builder.setContentTitle(updataServer3.getString(updataServer3.titleId));
                UpdataServer.this.builder.setContentText(UpdataServer.this.getString(R.string.settingAppDownComplete));
                UpdataServer.this.builder.setContentIntent(UpdataServer.this.updatePendingIntent);
                UpdataServer updataServer4 = UpdataServer.this;
                updataServer4.updateNotification = updataServer4.builder.build();
                UpdataServer.this.updateNotification.defaults = 1;
                UpdataServer.this.updateNotificationManager.notify(UpdataServer.NOTIFICATION_FLAG, UpdataServer.this.updateNotification);
            } else if (i != 1) {
                UpdataServer updataServer5 = UpdataServer.this;
                updataServer5.stopService(updataServer5.updateIntent);
            } else {
                if (UpdataServer.this.appInfo != null) {
                    if (UpdataServer.this.appInfo.getRequired().equals("y")) {
                        UpdataServer.this.updateIntent = new Intent(UpdataServer.this, MandatoryUpgradeActivity.class);
                    } else {
                        UpdataServer.this.updateIntent = new Intent(UpdataServer.this, AboutOkOkActivity.class);
                    }
                }
                UpdataServer.this.updateIntent.putExtra(JsonAppUpdateInfo.JSON_APP_UPDATE_FLAG, UpdataServer.this.appInfo);
                if (Build.VERSION.SDK_INT >= 31) {
                    UpdataServer updataServer6 = UpdataServer.this;
                    updataServer6.updatePendingIntent = PendingIntent.getActivity(updataServer6, 0, updataServer6.updateIntent, 67108864);
                } else {
                    UpdataServer updataServer7 = UpdataServer.this;
                    updataServer7.updatePendingIntent = PendingIntent.getActivity(updataServer7, 0, updataServer7.updateIntent, 0);
                }
                UpdataServer.this.builder.setContentIntent(UpdataServer.this.updatePendingIntent);
                UpdataServer.this.builder.setContentText(UpdataServer.this.getString(R.string.settingAppDownFailed));
                UpdataServer updataServer8 = UpdataServer.this;
                updataServer8.updateNotification = updataServer8.builder.build();
                UpdataServer.this.updateNotification.flags = 16;
                UpdataServer.this.updateNotification.defaults = 1;
                UpdataServer.this.updateNotificationManager.notify(UpdataServer.NOTIFICATION_FLAG, UpdataServer.this.updateNotification);
            }
            return true;
        }
    });

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (intent != null) {
            this.titleId = intent.getIntExtra("titleId", 0);
            JsonAppUpdateInfo jsonAppUpdateInfo = (JsonAppUpdateInfo) intent.getSerializableExtra(JsonAppUpdateInfo.JSON_APP_UPDATE_FLAG);
            this.appInfo = jsonAppUpdateInfo;
            if (jsonAppUpdateInfo != null) {
                this.url = "https://api.chips-cloud.com/v3/btweigh/apk/" + this.appInfo.getUrl();
            }
            if ("mounted".equals(Environment.getExternalStorageState())) {
                this.updateDir = new File(Environment.getExternalStorageDirectory(), FileUtil.CHIPSEA_ROOT_DIR);
                this.updateFile = new File(this.updateDir.getPath(), getResources().getString(this.titleId) + ".apk");
            }
            this.updateNotificationManager = (NotificationManager) getSystemService("notification");
            this.updateIntent = new Intent(this, NewMainActivity.class);
            if (Build.VERSION.SDK_INT >= 31) {
                this.updatePendingIntent = PendingIntent.getActivity(this, 0, this.updateIntent, 67108864);
            } else {
                this.updatePendingIntent = PendingIntent.getActivity(this, 0, this.updateIntent, 0);
            }
            Notification.Builder builder = new Notification.Builder(this);
            this.builder = builder;
            builder.setContentTitle(getString(this.titleId));
            this.builder.setSmallIcon(R.mipmap.icon);
            this.builder.setContentText(getString(R.string.settingAppDownStart));
            this.builder.setContentIntent(this.updatePendingIntent);
            Notification build = this.builder.build();
            this.updateNotification = build;
            build.flags = 16;
            this.updateNotificationManager.notify(NOTIFICATION_FLAG, this.updateNotification);
            new Thread(new updateRunnable()).start();
        }
        return super.onStartCommand(intent, i, i2);
    }

    /* loaded from: classes.dex */
    class updateRunnable implements Runnable {
        Message message;

        updateRunnable() {
            this.message = UpdataServer.this.updateHandler.obtainMessage();
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (!UpdataServer.this.updateDir.exists()) {
                    UpdataServer.this.updateDir.mkdirs();
                }
                if (!UpdataServer.this.updateFile.exists()) {
                    UpdataServer.this.updateFile.createNewFile();
                }
                UpdataServer updataServer = UpdataServer.this;
                if (updataServer.downloadUpdateFile(updataServer.url, UpdataServer.this.updateFile) > 0) {
                    this.message.what = 0;
                }
            } catch (Exception e) {
                e.printStackTrace();
                this.message.what = 1;
            }
            UpdataServer.this.updateHandler.sendMessage(this.message);
        }
    }

    public long downloadUpdateFile(String str, File file) throws Exception {
        Throwable th;
        FileOutputStream fileOutputStream;
        InputStream inputStream;
        HttpsURLConnection httpsURLConnection = null;
        try {
            URL url = new URL(str);
            LogUtil.i("http", "WEB_IP: " + str);
            HttpsURLConnection httpsURLConnection2 = (HttpsURLConnection) url.openConnection();
            try {
                httpsURLConnection2.setRequestProperty("Accept-Encoding", "identity");
                httpsURLConnection2.setConnectTimeout(10000);
                httpsURLConnection2.setReadTimeout(20000);
                int contentLength = httpsURLConnection2.getContentLength();
                LogUtil.i("http" + httpsURLConnection2.getContentType(), "updateTotalSize: " + contentLength);
                if (httpsURLConnection2.getResponseCode() != 404) {
                    inputStream = httpsURLConnection2.getInputStream();
                    try {
                        fileOutputStream = new FileOutputStream(file, false);
                        try {
                            byte[] bArr = new byte[4096];
                            long j = 0;
                            int i = 0;
                            while (true) {
                                int read = inputStream.read(bArr);
                                if (read <= 0) {
                                    break;
                                }
                                fileOutputStream.write(bArr, 0, read);
                                j += (long) read;
                                if (i == 0 || ((int) ((100 * j) / ((long) contentLength))) - 10 > i) {
                                    i += 3;
                                    LogUtil.i("http", "totalSize: " + j);
                                    showDownLoadProgress((((int) j) * 100) / contentLength, j, contentLength);
                                }
                            }
                            if (httpsURLConnection2 != null) {
                                httpsURLConnection2.disconnect();
                            }
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            fileOutputStream.close();
                            return j;
                        } catch (Throwable th2) {
                            th = th2;
                            httpsURLConnection = httpsURLConnection2;
                            if (httpsURLConnection != null) {
                                httpsURLConnection.disconnect();
                            }
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            if (fileOutputStream != null) {
                                fileOutputStream.close();
                            }
                            throw th;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        fileOutputStream = null;
                    }
                } else {
                    throw new Exception("fail!");
                }
            } catch (Throwable th4) {
                th = th4;
                inputStream = null;
                fileOutputStream = null;
            }
        } catch (Throwable th5) {
            th = th5;
            inputStream = null;
            fileOutputStream = null;
        }
    }

    private void showDownLoadProgress(int i, long j, int i2) {
        RemoteViews remoteViews = new RemoteViews(getPackageName(), R.layout.item_download_notice);
        remoteViews.setImageViewResource(R.id.download_image, R.mipmap.icon);
        remoteViews.setTextViewText(R.id.download_text, getString(R.string.settingAppDown) + i + "%");
        this.updateNotification.contentView = remoteViews;
        remoteViews.setProgressBar(R.id.download_progress_horizontal, i2, (int) j, false);
        this.updateNotificationManager.notify(NOTIFICATION_FLAG, this.updateNotification);
    }
}
