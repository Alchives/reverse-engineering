package com.chipsea.mode.json;

import com.chipsea.mode.RoleDataInfo;
import java.util.List;

/* loaded from: classes.dex */
public class JsonSyncRoleDataInfo {
    public static final String ACTION = "m=Profile&a=syncAndCalculate";
    public static final String KEY = "syncAndCalculate";
    private int account_id;
    private List<RoleDataInfo> role_data;
    private int role_id;
    private String sync_time;

    public List<RoleDataInfo> getRole_data() {
        return this.role_data;
    }

    public void setRole_data(List<RoleDataInfo> list) {
        this.role_data = list;
    }

    public int getAccount_id() {
        return this.account_id;
    }

    public void setAccount_id(int i) {
        this.account_id = i;
    }

    public int getRole_id() {
        return this.role_id;
    }

    public void setRole_id(int i) {
        this.role_id = i;
    }

    public String getSync_time() {
        return this.sync_time;
    }

    public void setSync_time(String str) {
        this.sync_time = str;
    }

    public String toString() {
        return "JsonSaveWeighInfo [account_id=" + this.account_id + ", role_id=" + this.role_id + ", sync_time=" + this.sync_time + ", role_data=" + this.role_data + "]";
    }
}
