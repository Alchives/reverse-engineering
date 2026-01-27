package com.chipsea.mode;

/* loaded from: classes.dex */
public class ParamStandardInfo {
    float code;
    int level;
    String name;
    float value;

    public String toString() {
        return "ParamStandardInfo [name=" + this.name + ", value=" + this.value + ", level=" + this.level + ", code=" + this.code + "]";
    }

    public float getCode() {
        return this.code;
    }

    public void setCode(float f) {
        this.code = f;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public float getValue() {
        return this.value;
    }

    public void setValue(float f) {
        this.value = f;
    }

    public int getLevel() {
        return this.level;
    }

    public void setLevel(int i) {
        this.level = i;
    }
}
