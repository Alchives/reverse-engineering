package com.chipsea.code;

import android.app.Application;
import android.content.Context;

/* loaded from: classes.dex */
public class MyAplication extends Application {
    private static Context context;
    public static final String[] dangerousPermissions31 = {"android.permission.ACCESS_FINE_LOCATION", "android.permission.BLUETOOTH", "android.permission.BLUETOOTH_ADMIN", "android.permission.BLUETOOTH_SCAN", "android.permission.BLUETOOTH_CONNECT"};
    public static final String[] dangerousPermissions = {"android.permission.ACCESS_FINE_LOCATION"};

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        context = getApplicationContext();
    }

    public static Context getContext() {
        return context;
    }
}
