package com.chipsea.mode.json;

import com.chipsea.mode.PushInfo;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class JsonPushInfo {
    private ArrayList<PushInfo> info;

    public ArrayList<PushInfo> getInfo() {
        return this.info;
    }

    public static Type getType() {
        return new TypeToken<JsonPushInfo>() { // from class: com.chipsea.mode.json.JsonPushInfo.1
        }.getType();
    }

    public void setInfo(ArrayList<PushInfo> arrayList) {
        this.info = arrayList;
    }

    public String toString() {
        return "JsonFLastArtcleInfo [info=" + this.info + "]";
    }
}
