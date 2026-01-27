package com.chipsea.btcontrol.helper;

import android.view.View;

/* loaded from: classes.dex */
public abstract class HeadParm {
    int currentImge;
    HeadViewSet headViewSet;
    String msg;
    int state;

    public abstract void onBLEStateClick(View view);

    public abstract void onHeadImgeClick(View view);

    public abstract void onHistotyClick(View view);

    public abstract void onMatchClick(View view);

    public abstract void onMenuClick(View view);

    public abstract void onRoleAdd(View view);

    public abstract void onShare(View view);

    public void setBluetoothState(int i, String str, int i2) {
        this.state = i;
        this.msg = str;
        this.currentImge = i2;
        HeadViewSet headViewSet = this.headViewSet;
        if (headViewSet != null) {
            headViewSet.setBLEState(i, str, i2);
        }
    }

    public int getState() {
        return this.state;
    }

    public void setState(int i) {
        this.state = i;
    }

    public String getMsg() {
        return this.msg;
    }

    public void setMsg(String str) {
        this.msg = str;
    }

    public int getCurrentImge() {
        return this.currentImge;
    }

    public void setCurrentImge(int i) {
        this.currentImge = i;
    }

    public HeadViewSet getHeadViewSet() {
        return this.headViewSet;
    }

    public void setHeadViewSet(HeadViewSet headViewSet) {
        this.headViewSet = headViewSet;
    }
}
