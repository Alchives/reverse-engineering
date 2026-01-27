package com.chipsea.mode.json;

import com.chipsea.mode.CategoryInfo;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class JsonCategoryInfo {
    private ArrayList<CategoryInfo> cate;

    public static Type getType() {
        return new TypeToken<JsonCategoryInfo>() { // from class: com.chipsea.mode.json.JsonCategoryInfo.1
        }.getType();
    }

    public ArrayList<CategoryInfo> getCate() {
        return this.cate;
    }

    public void setCate(ArrayList<CategoryInfo> arrayList) {
        this.cate = arrayList;
    }

    public String toString() {
        return "JsonCategoryInfo{cate=" + this.cate + '}';
    }
}
