package com.chipsea.code.db;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.chipsea.mode.RoleDataInfo;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class RoleDataMonthDBUtil {
    public static final String CREATE_TABLE_ROLE_DATA_MONTH = "create table if not exists cs_role_data_month (id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)";
    private static RoleDataMonthDBUtil instance;
    private Context context;
    private DBUtil mDBUtil;

    private RoleDataMonthDBUtil(Context context) {
        this.context = context;
        this.mDBUtil = DBUtil.getInstance(context);
    }

    public static RoleDataMonthDBUtil getInstance(Context context) {
        if (instance == null) {
            instance = new RoleDataMonthDBUtil(context);
        }
        return instance;
    }

    public long createRoleDataMonth(RoleDataInfo roleDataInfo) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("id", Long.valueOf(roleDataInfo.getId()));
        contentValues.put("weight", Float.valueOf(roleDataInfo.getWeight()));
        contentValues.put("weight_time", roleDataInfo.getWeight_time());
        contentValues.put("bmi", Float.valueOf(roleDataInfo.getBmi()));
        contentValues.put("axunge", Float.valueOf(roleDataInfo.getAxunge()));
        contentValues.put("bone", Float.valueOf(roleDataInfo.getBone()));
        contentValues.put("muscle", Float.valueOf(roleDataInfo.getMuscle()));
        contentValues.put("water", Float.valueOf(roleDataInfo.getWater()));
        contentValues.put("metabolism", Float.valueOf(roleDataInfo.getMetabolism()));
        contentValues.put("body_age", Float.valueOf(roleDataInfo.getBody_age()));
        contentValues.put("viscera", Float.valueOf(roleDataInfo.getViscera()));
        contentValues.put("account_id", Integer.valueOf(roleDataInfo.getAccount_id()));
        contentValues.put("role_id", Integer.valueOf(roleDataInfo.getRole_id()));
        contentValues.put("sync_time", roleDataInfo.getSync_time());
        return this.mDBUtil.insert("cs_role_data_month", contentValues);
    }

    public int removeRoleDataMonth(int i) {
        return this.mDBUtil.delete("cs_role_data_month", "role_id=?", new String[]{String.valueOf(i)});
    }

    public int removeRoleDataMonthByTime(String str) {
        return this.mDBUtil.delete("cs_role_data_month", "weight_time=?", new String[]{str});
    }

    public int modifyRoleDataMonth(RoleDataInfo roleDataInfo) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("id", Long.valueOf(roleDataInfo.getId()));
        contentValues.put("weight", Float.valueOf(roleDataInfo.getWeight()));
        contentValues.put("weight_time", roleDataInfo.getWeight_time());
        contentValues.put("bmi", Float.valueOf(roleDataInfo.getBmi()));
        contentValues.put("axunge", Float.valueOf(roleDataInfo.getAxunge()));
        contentValues.put("bone", Float.valueOf(roleDataInfo.getBone()));
        contentValues.put("muscle", Float.valueOf(roleDataInfo.getMuscle()));
        contentValues.put("water", Float.valueOf(roleDataInfo.getWater()));
        contentValues.put("metabolism", Float.valueOf(roleDataInfo.getMetabolism()));
        contentValues.put("body_age", Float.valueOf(roleDataInfo.getBody_age()));
        contentValues.put("viscera", Float.valueOf(roleDataInfo.getViscera()));
        contentValues.put("account_id", Integer.valueOf(roleDataInfo.getAccount_id()));
        contentValues.put("role_id", Integer.valueOf(roleDataInfo.getRole_id()));
        contentValues.put("sync_time", roleDataInfo.getSync_time());
        return this.mDBUtil.update("cs_role_data_month", roleDataInfo.getId(), contentValues);
    }

    public int modifyRoleDataMonthByTime(RoleDataInfo roleDataInfo) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("id", Long.valueOf(roleDataInfo.getId()));
        contentValues.put("weight", Float.valueOf(roleDataInfo.getWeight()));
        contentValues.put("weight_time", roleDataInfo.getWeight_time());
        contentValues.put("bmi", Float.valueOf(roleDataInfo.getBmi()));
        contentValues.put("axunge", Float.valueOf(roleDataInfo.getAxunge()));
        contentValues.put("bone", Float.valueOf(roleDataInfo.getBone()));
        contentValues.put("muscle", Float.valueOf(roleDataInfo.getMuscle()));
        contentValues.put("water", Float.valueOf(roleDataInfo.getWater()));
        contentValues.put("metabolism", Float.valueOf(roleDataInfo.getMetabolism()));
        contentValues.put("body_age", Float.valueOf(roleDataInfo.getBody_age()));
        contentValues.put("viscera", Float.valueOf(roleDataInfo.getViscera()));
        contentValues.put("account_id", Integer.valueOf(roleDataInfo.getAccount_id()));
        contentValues.put("role_id", Integer.valueOf(roleDataInfo.getRole_id()));
        contentValues.put("sync_time", roleDataInfo.getSync_time());
        return this.mDBUtil.update("cs_role_data_month", roleDataInfo.getWeight_time(), roleDataInfo.getRole_id(), contentValues);
    }

    public ArrayList<RoleDataInfo> findRoleDataMonthAllByRoleId(int i) {
        ArrayList<RoleDataInfo> arrayList;
        synchronized (this.mDBUtil) {
            arrayList = new ArrayList<>();
            SQLiteDatabase writableDatabase = this.mDBUtil.getWritableDatabase();
            Cursor rawQuery = writableDatabase.rawQuery("select * from cs_role_data_month where role_id=" + i, null);
            while (rawQuery.moveToNext()) {
                RoleDataInfo roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) rawQuery.getInt(0));
                roleDataInfo.setWeight(rawQuery.getFloat(1));
                roleDataInfo.setWeight_time(rawQuery.getString(2));
                roleDataInfo.setBmi(rawQuery.getFloat(3));
                roleDataInfo.setAxunge(rawQuery.getFloat(4));
                roleDataInfo.setBone(rawQuery.getFloat(5));
                roleDataInfo.setMuscle(rawQuery.getFloat(6));
                roleDataInfo.setWater(rawQuery.getFloat(7));
                roleDataInfo.setMetabolism(rawQuery.getFloat(8));
                roleDataInfo.setBody_age(rawQuery.getFloat(9));
                roleDataInfo.setViscera(rawQuery.getFloat(10));
                roleDataInfo.setAccount_id(rawQuery.getInt(11));
                roleDataInfo.setRole_id(rawQuery.getInt(12));
                roleDataInfo.setSync_time(rawQuery.getString(13));
                arrayList.add(roleDataInfo);
            }
            rawQuery.close();
            writableDatabase.close();
        }
        return arrayList;
    }

    public RoleDataInfo findRoleDataMonthById(int i) {
        RoleDataInfo roleDataInfo;
        synchronized (this.mDBUtil) {
            roleDataInfo = null;
            SQLiteDatabase writableDatabase = this.mDBUtil.getWritableDatabase();
            Cursor rawQuery = writableDatabase.rawQuery("select * from cs_role_data_month where id=?", new String[]{"" + i});
            while (rawQuery.moveToNext()) {
                roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) rawQuery.getInt(0));
                roleDataInfo.setWeight(rawQuery.getFloat(1));
                roleDataInfo.setWeight_time(rawQuery.getString(2));
                roleDataInfo.setBmi(rawQuery.getFloat(3));
                roleDataInfo.setAxunge(rawQuery.getFloat(4));
                roleDataInfo.setBone(rawQuery.getFloat(5));
                roleDataInfo.setMuscle(rawQuery.getFloat(6));
                roleDataInfo.setWater(rawQuery.getFloat(7));
                roleDataInfo.setMetabolism(rawQuery.getFloat(8));
                roleDataInfo.setBody_age(rawQuery.getFloat(9));
                roleDataInfo.setViscera(rawQuery.getFloat(10));
                roleDataInfo.setAccount_id(rawQuery.getInt(11));
                roleDataInfo.setRole_id(rawQuery.getInt(12));
                roleDataInfo.setSync_time(rawQuery.getString(13));
            }
            rawQuery.close();
            writableDatabase.close();
        }
        return roleDataInfo;
    }

    public RoleDataInfo findRoleDataMonthByTime(String str, int i) {
        RoleDataInfo roleDataInfo;
        synchronized (this.mDBUtil) {
            roleDataInfo = null;
            SQLiteDatabase writableDatabase = this.mDBUtil.getWritableDatabase();
            Cursor rawQuery = writableDatabase.rawQuery("select * from cs_role_data_month where weight_time=? and role_id=?", new String[]{str, String.valueOf(i)});
            while (rawQuery.moveToNext()) {
                roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) rawQuery.getInt(0));
                roleDataInfo.setWeight(rawQuery.getFloat(1));
                roleDataInfo.setWeight_time(rawQuery.getString(2));
                roleDataInfo.setBmi(rawQuery.getFloat(3));
                roleDataInfo.setAxunge(rawQuery.getFloat(4));
                roleDataInfo.setBone(rawQuery.getFloat(5));
                roleDataInfo.setMuscle(rawQuery.getFloat(6));
                roleDataInfo.setWater(rawQuery.getFloat(7));
                roleDataInfo.setMetabolism(rawQuery.getFloat(8));
                roleDataInfo.setBody_age(rawQuery.getFloat(9));
                roleDataInfo.setViscera(rawQuery.getFloat(10));
                roleDataInfo.setAccount_id(rawQuery.getInt(11));
                roleDataInfo.setRole_id(rawQuery.getInt(12));
                roleDataInfo.setSync_time(rawQuery.getString(13));
            }
            rawQuery.close();
            writableDatabase.close();
        }
        return roleDataInfo;
    }

    public ArrayList<RoleDataInfo> findRoleDataMonthBetweenTime(int i, String str, String str2) {
        return RoleDataDBUtil.getInstance(this.context).findRoleDataBetweenTime("cs_role_data_month", "weight_time", i, str, str2);
    }
}
