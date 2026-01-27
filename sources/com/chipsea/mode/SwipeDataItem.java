package com.chipsea.mode;

/* loaded from: classes.dex */
public class SwipeDataItem {
    String ImgeUrl;
    float axunge;
    String date;
    boolean hasHeadable;
    String nickName;
    byte scaleProperty;
    String scaleWeight;
    String time;
    float weight;

    public String getScaleWeight() {
        return this.scaleWeight;
    }

    public void setScaleWeight(String str) {
        this.scaleWeight = str;
    }

    public byte getScaleProperty() {
        return this.scaleProperty;
    }

    public void setScaleProperty(byte b) {
        this.scaleProperty = b;
    }

    public String getImgeUrl() {
        return this.ImgeUrl;
    }

    public void setImgeUrl(String str) {
        this.ImgeUrl = str;
    }

    public String getNickName() {
        return this.nickName;
    }

    public void setNickName(String str) {
        this.nickName = str;
    }

    public String getDate() {
        return this.date;
    }

    public void setDate(String str) {
        this.date = str;
    }

    public String getTime() {
        return this.time;
    }

    public void setTime(String str) {
        this.time = str;
    }

    public float getWeight() {
        return this.weight;
    }

    public void setWeight(float f) {
        this.weight = f;
    }

    public float getAxunge() {
        return this.axunge;
    }

    public void setAxunge(float f) {
        this.axunge = f;
    }

    public boolean isHasHeadable() {
        return this.hasHeadable;
    }

    public void setHasHeadable(boolean z) {
        this.hasHeadable = z;
    }

    public String toString() {
        return "SwipeDataItem{ImgeUrl='" + this.ImgeUrl + "', nickName='" + this.nickName + "', date='" + this.date + "', time='" + this.time + "', weight=" + this.weight + ", axunge=" + this.axunge + ", hasHeadable=" + this.hasHeadable + '}';
    }
}
