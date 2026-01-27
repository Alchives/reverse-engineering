package com.chipsea.mode;

import java.io.Serializable;

/* loaded from: classes.dex */
public class ProductInfo implements Serializable {
    public static final int COMPANY_ID = 23;
    private static final long serialVersionUID = 1;
    private int count = 3;
    private String address = "";
    private String phone = "";
    private String name = "";
    private String desc = "";
    private String contact = "";

    public String getDesc() {
        return this.desc;
    }

    public void setDesc(String str) {
        this.desc = str;
    }

    public String getContact() {
        return this.contact;
    }

    public void setContact(String str) {
        this.contact = str;
    }

    public int getCount() {
        return this.count;
    }

    public String getName() {
        return this.name;
    }

    public void setName(String str) {
        this.name = str;
    }

    public String getAddress() {
        return this.address;
    }

    public void setAddress(String str) {
        this.address = str;
    }

    public String getPhone() {
        return this.phone;
    }

    public void setPhone(String str) {
        this.phone = str;
    }

    @Override // java.lang.Object
    public String toString() {
        return "ProductInfo [address=" + this.address + ", phone=" + this.phone + ", name=" + this.name + ", desc=" + this.desc + ", contact=" + this.contact + "]";
    }
}
