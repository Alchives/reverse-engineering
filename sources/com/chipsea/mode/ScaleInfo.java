package com.chipsea.mode;

import java.io.Serializable;

/* loaded from: classes.dex */
public class ScaleInfo implements Serializable {
    public static final String MAC = "MAC_ADDRESS";
    private static final long serialVersionUID = 1;
    private int account_id;
    private int id;
    private String last_time;
    private String mac;
    private String name;
    private String procotalType;
    private int product_id;
    private int type_id = -1;
    private int version;

    public String getProcotalType() {
        return this.procotalType;
    }

    public void setProcotalType(String str) {
        this.procotalType = str;
    }

    public int getVersion() {
        return this.version;
    }

    public void setVersion(int i) {
        this.version = i;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public int getAccount_id() {
        return this.account_id;
    }

    public void setAccount_id(int i) {
        this.account_id = i;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getMac() {
        return this.mac;
    }

    public void setMac(String str) {
        this.mac = str;
    }

    public int getType_id() {
        return this.type_id;
    }

    public void setType_id(int i) {
        this.type_id = i;
    }

    public String getLast_time() {
        return this.last_time;
    }

    public void setLast_time(String str) {
        this.last_time = str;
    }

    public int getProduct_id() {
        return this.product_id;
    }

    public void setProduct_id(int i) {
        this.product_id = i;
    }

    @Override // java.lang.Object
    public String toString() {
        return "ScaleInfo [id=" + this.id + ", account_id=" + this.account_id + ", name=" + this.name + ", mac=" + this.mac + ", type_id=" + this.type_id + ", last_time=" + this.last_time + ", product_id=" + this.product_id + ", version=" + this.version + ", procotalType=" + this.procotalType + "]";
    }
}
