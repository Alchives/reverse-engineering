package com.chipsea.mode.json;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializationContext;
import com.google.gson.JsonSerializer;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.List;

/* loaded from: classes.dex */
public class JsonRoleDataIdInfo {
    private List<List> added;
    private List<List> deleted;
    private long lastsync;
    private long role_id;

    public String toString() {
        return "JsonRoleDataIdInfo{role_id=" + this.role_id + ", lastsync=" + this.lastsync + ", added=" + this.added + ", deleted=" + this.deleted + '}';
    }

    public long getRole_id() {
        return this.role_id;
    }

    public void setRole_id(long j) {
        this.role_id = j;
    }

    public static Type getType() {
        return new TypeToken<JsonRoleDataIdInfo>() { // from class: com.chipsea.mode.json.JsonRoleDataIdInfo.1
        }.getType();
    }

    public long getLastsync() {
        return this.lastsync;
    }

    public void setLastsync(long j) {
        this.lastsync = j;
    }

    public List<List> getAdded() {
        return this.added;
    }

    public void setAdded(List<List> list) {
        this.added = list;
    }

    public List<List> getDeleted() {
        return this.deleted;
    }

    public void setDeleted(List<List> list) {
        this.deleted = list;
    }

    public static JsonRoleDataIdInfo gson(Object obj) {
        Gson create = new GsonBuilder().registerTypeAdapter(Double.class, new JsonSerializer<Double>() { // from class: com.chipsea.mode.json.JsonRoleDataIdInfo.2
            public JsonElement serialize(Double d, Type type, JsonSerializationContext jsonSerializationContext) {
                if (d.doubleValue() == ((double) d.longValue())) {
                    return new JsonPrimitive((Number) Long.valueOf(d.longValue()));
                }
                return new JsonPrimitive((Number) d);
            }
        }).create();
        return (JsonRoleDataIdInfo) create.fromJson(create.toJson(obj), (Class<Object>) JsonRoleDataIdInfo.class);
    }
}
