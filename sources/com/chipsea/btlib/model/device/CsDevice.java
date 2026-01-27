package com.chipsea.btlib.model.device;

/* loaded from: classes.dex */
public class CsDevice {
    private String btMac;
    private String btName;
    private int product_id;

    public int getProduct_id() {
        return this.product_id;
    }

    public void setProduct_id(int i) {
        this.product_id = i;
    }

    public void setBtName(String str) {
        this.btName = str;
    }

    public void setBtMac(String str) {
        this.btMac = str;
    }

    public String getBtName() {
        return this.btName;
    }

    public String getBtMac() {
        return this.btMac;
    }

    public String toString() {
        return "CsDevice [product_id=" + this.product_id + ", btName=" + this.btName + ", btMac=" + this.btMac + "]";
    }
}
