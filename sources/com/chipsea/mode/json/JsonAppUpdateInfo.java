package com.chipsea.mode.json;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.io.Serializable;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class JsonAppUpdateInfo implements Serializable {
    public static final String JSON_APP_UPDATE_FLAG = "JsonAppUpdateInfo";
    private static final long serialVersionUID = 1;
    private int company_id;
    private String content;
    private int id;
    private String region;
    private String required;
    private String system_version;
    private String upgrade_time;
    private String url;
    private String version;

    @Override // java.lang.Object
    public String toString() {
        return "JsonAppUpdateInfo{company_id=" + this.company_id + ", region='" + this.region + "', required='" + this.required + "', version='" + this.version + "', url='" + this.url + "', upgrade_time='" + this.upgrade_time + "', content='" + this.content + "', system_version='" + this.system_version + "', id=" + this.id + '}';
    }

    public String getRegion() {
        return this.region;
    }

    public void setRegion(String str) {
        this.region = str;
    }

    public String getRequired() {
        return this.required;
    }

    public void setRequired(String str) {
        this.required = str;
    }

    public static Type getType() {
        return new TypeToken<JsonAppUpdateInfo>() { // from class: com.chipsea.mode.json.JsonAppUpdateInfo.1
        }.getType();
    }

    public int getCompany_id() {
        return this.company_id;
    }

    public void setCompany_id(int i) {
        this.company_id = i;
    }

    public String getContent() {
        return this.content;
    }

    public void setContent(String str) {
        this.content = str;
    }

    public String getSystem_version() {
        return this.system_version;
    }

    public void setSystem_version(String str) {
        this.system_version = str;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public String getVersion() {
        return this.version;
    }

    public void setVersion(String str) {
        this.version = str;
    }

    public String getUrl() {
        return this.url;
    }

    public void setUrl(String str) {
        this.url = str;
    }

    public String getUpgrade_time() {
        return this.upgrade_time;
    }

    public void setUpgrade_time(String str) {
        this.upgrade_time = str;
    }

    public static JsonAppUpdateInfo gson(Object obj) {
        Gson gson = new Gson();
        return (JsonAppUpdateInfo) gson.fromJson(gson.toJson(obj), (Class<Object>) JsonAppUpdateInfo.class);
    }
}
