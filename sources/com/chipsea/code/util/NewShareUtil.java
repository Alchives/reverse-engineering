package com.chipsea.code.util;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import androidx.core.content.FileProvider;
import java.io.File;

/* loaded from: classes.dex */
public class NewShareUtil {
    private static final String TAG = "NewShareUtil";

    public static void toShare(Context context, String str) {
        Uri uri;
        Intent intent = new Intent();
        intent.addFlags(3);
        intent.setAction("android.intent.action.SEND");
        int i = context.getApplicationInfo().targetSdkVersion;
        File file = new File(str);
        if (i < 24 || Build.VERSION.SDK_INT < 24) {
            uri = Uri.fromFile(file);
        } else {
            uri = FileProvider.getUriForFile(context, "com.leaone.btcontrol.en.fileprovider", file);
        }
        LogUtil.i(TAG, "uri:" + uri);
        intent.putExtra("android.intent.extra.STREAM", uri);
        intent.setType("image/*");
        context.startActivity(Intent.createChooser(intent, "分享到："));
    }
}
