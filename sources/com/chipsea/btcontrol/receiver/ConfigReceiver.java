package com.chipsea.btcontrol.receiver;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;

/* loaded from: classes.dex */
public class ConfigReceiver extends BroadcastReceiver {
    private static final String TAG = "ConfigReceiver";

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent != null && "android.intent.action.CONFIGURATION_CHANGED".equals(intent.getAction())) {
            Toast.makeText(context, "变化了", 0).show();
        }
    }
}
