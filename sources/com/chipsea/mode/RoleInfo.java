package com.chipsea.mode;

import java.io.Serializable;

/* loaded from: classes.dex */
public class RoleInfo implements Serializable {
    public static final String ROLE_KEY = "RoleInfo";
    private static final long serialVersionUID = 1;
    private int account_id;
    private String birthday;
    private String create_time;
    private int current_state;
    private int height;
    private String icon_content;
    private String icon_image_create_time;
    private String icon_image_path;
    private int id;
    private String modify_time;
    private String nickname;
    private String period_time;
    private String sex;
    private String sync_time;
    private float weight_goal;

    public float getWeight_goal() {
        return this.weight_goal;
    }

    public void setWeight_goal(float f) {
        this.weight_goal = f;
    }

    public String getSync_time() {
        return this.sync_time;
    }

    public void setSync_time(String str) {
        this.sync_time = str;
    }

    public String getIcon_image_path() {
        return this.icon_image_path;
    }

    public void setIcon_image_path(String str) {
        this.icon_image_path = str;
    }

    public String getIcon_image_create_time() {
        return this.icon_image_create_time;
    }

    public void setIcon_image_create_time(String str) {
        this.icon_image_create_time = str;
    }

    public String getIcon_content() {
        return this.icon_content;
    }

    public void setIcon_content(String str) {
        this.icon_content = str;
    }

    public String getPeriod_time() {
        return this.period_time;
    }

    public void setPeriod_time(String str) {
        this.period_time = str;
    }

    public int getAccount_id() {
        return this.account_id;
    }

    public void setAccount_id(int i) {
        this.account_id = i;
    }

    public int getId() {
        return this.id;
    }

    public void setId(int i) {
        this.id = i;
    }

    public String getNickname() {
        return this.nickname;
    }

    public void setNickname(String str) {
        this.nickname = str;
    }

    public int getHeight() {
        return this.height;
    }

    public void setHeight(int i) {
        this.height = i;
    }

    public String getSex() {
        return this.sex;
    }

    public void setSex(String str) {
        this.sex = str;
    }

    public String getBirthday() {
        return this.birthday;
    }

    public void setBirthday(String str) {
        this.birthday = str;
    }

    public String getCreate_time() {
        return this.create_time;
    }

    public void setCreate_time(String str) {
        this.create_time = str;
    }

    public String getModify_time() {
        return this.modify_time;
    }

    public void setModify_time(String str) {
        this.modify_time = str;
    }

    public int getCurrent_state() {
        return this.current_state;
    }

    public void setCurrent_state(int i) {
        this.current_state = i;
    }

    @Override // java.lang.Object
    public String toString() {
        return "RoleInfo [id=" + this.id + ", account_id=" + this.account_id + ", nickname=" + this.nickname + ", height=" + this.height + ", sex=" + this.sex + ", birthday=" + this.birthday + ", weight_goal=" + this.weight_goal + ", create_time=" + this.create_time + ", modify_time=" + this.modify_time + ", current_state=" + this.current_state + ", period_time=" + this.period_time + ", icon_content=" + this.icon_content + ", icon_image_path=" + this.icon_image_path + ", icon_image_create_time=" + this.icon_image_create_time + ", sync_time=" + this.sync_time + "]";
    }
}
