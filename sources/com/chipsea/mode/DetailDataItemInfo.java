package com.chipsea.mode;

import java.io.Serializable;

/* loaded from: classes.dex */
public class DetailDataItemInfo implements Serializable {
    private static final long serialVersionUID = 1;
    private int bgId;
    private String displayValue;
    private int imageId;
    private String unit;
    private float value;

    public static long getSerialVersionUID() {
        return 1;
    }

    public String getDisplayValue() {
        return this.displayValue;
    }

    public void setDisplayValue(String str) {
        this.displayValue = str;
    }

    public int getImageId() {
        return this.imageId;
    }

    public void setImageId(int i) {
        this.imageId = i;
    }

    public float getValue() {
        return this.value;
    }

    public void setValue(float f) {
        this.value = f;
    }

    public String getUnit() {
        return this.unit;
    }

    public void setUnit(String str) {
        this.unit = str;
    }

    public int getBgId() {
        return this.bgId;
    }

    public void setBgId(int i) {
        this.bgId = i;
    }
}
