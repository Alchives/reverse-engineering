package com.chipsea.mode;

/* loaded from: classes.dex */
public class CategoryInfo {
    private String bgcolor;
    private int id;
    private String title;
    private String title_en;

    public String getBgcolor() {
        return this.bgcolor;
    }

    public void setBgcolor(String str) {
        this.bgcolor = str;
    }

    public String getTitle_en() {
        return this.title_en;
    }

    public void setTitle_en(String str) {
        this.title_en = str;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public String toString() {
        return "JsonCategoryInfo{bgcolor=" + this.bgcolor + ", title_en='" + this.title_en + "', title='" + this.title + "', id=" + this.id + '}';
    }
}
