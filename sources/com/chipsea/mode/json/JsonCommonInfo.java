package com.chipsea.mode.json;

/* loaded from: classes.dex */
public class JsonCommonInfo {
    private int code;
    private Object data;
    private String msg;

    public String getMsg() {
        return this.msg;
    }

    public void setMsg(String str) {
        this.msg = str;
    }

    public int getCode() {
        return this.code;
    }

    public void setCode(int i) {
        this.code = i;
    }

    public Object getData() {
        return this.data;
    }

    public void setData(Object obj) {
        this.data = obj;
    }

    public String toString() {
        return "JsonCommonInfo [code=" + this.code + ", data=" + this.data + ", msg=" + this.msg + "]";
    }
}
