package com.chipsea.mode;

/* loaded from: classes.dex */
public class PushInfo {
    private int categories;
    private String cover;
    private int id;
    private String localUrl;
    private boolean preview;
    private String title;
    private long ts;
    private String uri;

    public boolean isPreview() {
        return this.preview;
    }

    public void setPreview(boolean z) {
        this.preview = z;
    }

    public String getLocalUrl() {
        return this.localUrl;
    }

    public void setLocalUrl(String str) {
        this.localUrl = str;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public long getTs() {
        return this.ts;
    }

    public void setTs(long j) {
        this.ts = j;
    }

    public String getCover() {
        return this.cover;
    }

    public void setCover(String str) {
        this.cover = str;
    }

    public String getUri() {
        return this.uri;
    }

    public void setUri(String str) {
        this.uri = str;
    }

    public int getCategories() {
        return this.categories;
    }

    public void setCategories(int i) {
        this.categories = i;
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(String str) {
        this.title = str;
    }

    public String toString() {
        return "PushInfo [id=" + this.id + ", cover=" + this.cover + ", localUrl=" + this.localUrl + ", uri=" + this.uri + ", categories=" + this.categories + ", title=" + this.title + ", ts=" + this.ts + ", preview=" + this.preview + "]";
    }
}
