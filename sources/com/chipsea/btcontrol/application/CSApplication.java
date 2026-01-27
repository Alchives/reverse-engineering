package com.chipsea.btcontrol.application;

import android.content.Context;
import androidx.multidex.MultiDex;
import com.chipsea.code.MyAplication;

/* loaded from: classes.dex */
public class CSApplication extends MyAplication {
    private void initDebug() {
    }

    @Override // com.chipsea.code.MyAplication, android.app.Application
    public void onCreate() {
        super.onCreate();
        initDebug();
    }

    @Override // android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        MultiDex.install(this);
    }
}
