package com.chipsea.mode.json;

import com.chipsea.mode.RoleDataInfo;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.Map;

/* loaded from: classes.dex */
public class JsonRoleDataWeekInfo {
    public static Type getType() {
        return new TypeToken<JsonRoleDataWeekInfo>() { // from class: com.chipsea.mode.json.JsonRoleDataWeekInfo.1
        }.getType();
    }

    public static Map<String, RoleDataInfo> gson(Object obj) {
        Gson gson = new Gson();
        return (Map) gson.fromJson(gson.toJson(obj), new TypeToken<Map<String, RoleDataInfo>>() { // from class: com.chipsea.mode.json.JsonRoleDataWeekInfo.2
        }.getType());
    }
}
