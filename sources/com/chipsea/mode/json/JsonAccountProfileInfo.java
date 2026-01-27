package com.chipsea.mode.json;

import com.chipsea.mode.RoleDataInfo;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class JsonAccountProfileInfo {
    private long lastsync;
    private ArrayList<RoleDataInfo> mdata;
    private int role_id;

    public static Type getType() {
        return new TypeToken<JsonAccountProfileInfo>() { // from class: com.chipsea.mode.json.JsonAccountProfileInfo.1
        }.getType();
    }

    public int getRole_id() {
        return this.role_id;
    }

    public void setRole_id(int i) {
        this.role_id = i;
    }

    public long getLastsync() {
        return this.lastsync;
    }

    public void setLastsync(long j) {
        this.lastsync = j;
    }

    public ArrayList<RoleDataInfo> getMdata() {
        return this.mdata;
    }

    public void setMdata(ArrayList<RoleDataInfo> arrayList) {
        this.mdata = arrayList;
    }

    public static JsonAccountProfileInfo gson(Object obj) {
        Gson gson = new Gson();
        return (JsonAccountProfileInfo) gson.fromJson(gson.toJson(obj), (Class<Object>) JsonAccountProfileInfo.class);
    }

    public String toString() {
        return "JsonAccountProfileInfo{role_id=" + this.role_id + ", lastsync=" + this.lastsync + ", mdata=" + this.mdata + '}';
    }
}
