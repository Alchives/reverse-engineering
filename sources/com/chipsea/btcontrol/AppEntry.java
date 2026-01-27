package com.chipsea.btcontrol;

import android.content.Context;
import android.content.Intent;
import com.chipsea.btcontrol.activity.InitActivity;

/* loaded from: classes.dex */
public class AppEntry {
    public static void welcome(Context context) {
        context.startActivity(new Intent(context, InitActivity.class));
    }
}
