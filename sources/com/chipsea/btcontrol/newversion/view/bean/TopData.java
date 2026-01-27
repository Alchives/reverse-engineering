package com.chipsea.btcontrol.newversion.view.bean;

import com.chipsea.mode.BaseInfo;

/* loaded from: classes.dex */
public class TopData implements BaseInfo {
    private String time;

    public void setTime(String str) {
        this.time = str;
    }

    @Override // com.chipsea.mode.BaseInfo
    public String getTime() {
        return this.time;
    }

    public String toString() {
        return "TopData{time='" + this.time + "'}";
    }
}
