package com.chipsea.btlib.model.device;

import java.util.ArrayList;

/* loaded from: classes.dex */
public class CsFatConfirm {
    private ArrayList<Integer> matchedRoleList;
    private byte scaleProperty;
    private String scaleWeight;
    private double weight;

    public double getWeight() {
        return this.weight;
    }

    public void setWeight(double d) {
        this.weight = d / 10.0d;
    }

    public byte getScaleProperty() {
        return this.scaleProperty;
    }

    public void setScaleProperty(byte b) {
        this.scaleProperty = b;
    }

    public String getScaleWeight() {
        return this.scaleWeight;
    }

    public void setScaleWeight(String str) {
        this.scaleWeight = str;
    }

    public ArrayList<Integer> getMatchedRoleList() {
        return this.matchedRoleList;
    }

    public void setMatchedRoleList(ArrayList<Integer> arrayList) {
        this.matchedRoleList = arrayList;
    }
}
