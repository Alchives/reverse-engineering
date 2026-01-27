package com.chipsea.code.db;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import com.chipsea.mode.RoleDataInfo;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class RoleDataDayDBUtil {
    public static final String CREATE_TABLE_ROLE_DATA_DAY = "create table if not exists cs_role_data_day(id bigint not null, weight float null,weight_time date null,bmi float null,axunge float null,bone float null,muscle float null,water float null,metabolism float null,body_age float null,viscera float null,account_id integer not null, role_id integer not null,sync_time date null)";
    private static final String TABLE_NAME = "cs_role_data_day";
    private static RoleDataDayDBUtil instance;
    private Context mContext;
    private DBUtil mDbUtil;

    public RoleDataDayDBUtil(Context context) {
        this.mDbUtil = DBUtil.getInstance(context);
        this.mContext = context;
    }

    public static RoleDataDayDBUtil getInstance(Context context) {
        if (instance == null) {
            instance = new RoleDataDayDBUtil(context);
        }
        return instance;
    }

    public long createRoleDataDay(RoleDataInfo roleDataInfo) {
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
        return this.mDbUtil.insert(TABLE_NAME, contentValues);
    }

    public int removeRoleDataDay(int i) {
        return this.mDbUtil.delete(TABLE_NAME, "role_id=?", new String[]{String.valueOf(i)});
    }

    public int removeRoleDataDayByTimeAndRoleId(String str, int i) {
        return this.mDbUtil.delete(TABLE_NAME, "weight_time=? and role_id=?", new String[]{str, String.valueOf(i)});
    }

    public int modifyRoleDataDay(RoleDataInfo roleDataInfo) {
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
        return this.mDbUtil.update(TABLE_NAME, roleDataInfo.getWeight_time(), roleDataInfo.getRole_id(), contentValues);
    }

    public ArrayList<RoleDataInfo> findRoleDataDayAllByRoleId(int i) {
        ArrayList<RoleDataInfo> arrayList;
        synchronized (this.mDbUtil) {
            arrayList = new ArrayList<>();
            Cursor query = this.mDbUtil.query("select * from cs_role_data_day");
            while (query.moveToNext()) {
                RoleDataInfo roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) query.getInt(0));
                roleDataInfo.setWeight(query.getFloat(1));
                roleDataInfo.setWeight_time(query.getString(2));
                roleDataInfo.setBmi(query.getFloat(3));
                roleDataInfo.setAxunge(query.getFloat(4));
                roleDataInfo.setBone(query.getFloat(5));
                roleDataInfo.setMuscle(query.getFloat(6));
                roleDataInfo.setWater(query.getFloat(7));
                roleDataInfo.setMetabolism(query.getFloat(8));
                roleDataInfo.setBody_age(query.getFloat(9));
                roleDataInfo.setViscera(query.getFloat(10));
                roleDataInfo.setAccount_id(query.getInt(11));
                roleDataInfo.setRole_id(query.getInt(12));
                roleDataInfo.setSync_time(query.getString(13));
                arrayList.add(roleDataInfo);
            }
            query.close();
        }
        return arrayList;
    }

    public RoleDataInfo finEarliestRoleDataByRoleId(int i) {
        RoleDataInfo roleDataInfo;
        synchronized (this.mDbUtil) {
            roleDataInfo = new RoleDataInfo();
            Cursor query = this.mDbUtil.query("select * from cs_role_data_day where role_id=" + i + " order by weight_time asc limit 0,1");
            while (query.moveToNext()) {
                roleDataInfo.setId((long) query.getInt(0));
                roleDataInfo.setWeight(query.getFloat(1));
                roleDataInfo.setWeight_time(query.getString(2));
                roleDataInfo.setBmi(query.getFloat(3));
                roleDataInfo.setAxunge(query.getFloat(4));
                roleDataInfo.setBone(query.getFloat(5));
                roleDataInfo.setMuscle(query.getFloat(6));
                roleDataInfo.setWater(query.getFloat(7));
                roleDataInfo.setMetabolism(query.getFloat(8));
                roleDataInfo.setBody_age(query.getFloat(9));
                roleDataInfo.setViscera(query.getFloat(10));
                roleDataInfo.setAccount_id(query.getInt(11));
                roleDataInfo.setRole_id(query.getInt(12));
                roleDataInfo.setSync_time(query.getString(13));
            }
            query.close();
        }
        return roleDataInfo;
    }

    public RoleDataInfo findLastRoleDataByTimeAndRoleId(String str, int i) {
        RoleDataInfo roleDataInfo;
        synchronized (this.mDbUtil) {
            roleDataInfo = null;
            Cursor query = this.mDbUtil.query("select * from cs_role_data_day where role_id=" + i + " and weight_time<datetime('" + str + "') and weight>0 order by weight_time desc limit 0,1");
            while (query.moveToNext()) {
                roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) query.getInt(0));
                roleDataInfo.setWeight(query.getFloat(1));
                roleDataInfo.setWeight_time(query.getString(2));
                roleDataInfo.setBmi(query.getFloat(3));
                roleDataInfo.setAxunge(query.getFloat(4));
                roleDataInfo.setBone(query.getFloat(5));
                roleDataInfo.setMuscle(query.getFloat(6));
                roleDataInfo.setWater(query.getFloat(7));
                roleDataInfo.setMetabolism(query.getFloat(8));
                roleDataInfo.setBody_age(query.getFloat(9));
                roleDataInfo.setViscera(query.getFloat(10));
                roleDataInfo.setAccount_id(query.getInt(11));
                roleDataInfo.setRole_id(query.getInt(12));
                roleDataInfo.setSync_time(query.getString(13));
            }
            query.close();
        }
        return roleDataInfo;
    }

    public ArrayList<RoleDataInfo> findRoleDataDayBetweenTime(int i, String str, String str2) {
        ArrayList<RoleDataInfo> arrayList;
        synchronized (this.mDbUtil) {
            arrayList = new ArrayList<>();
            SQLiteDatabase writableDatabase = this.mDbUtil.getWritableDatabase();
            Cursor rawQuery = writableDatabase.rawQuery("select * from cs_role_data_day where weight_time Between '" + str + "' and  '" + str2 + "' and role_id=" + i, null);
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

    public ArrayList<RoleDataInfo> findRoleDataBetweenTimeLess(int i, String str, String str2) {
        return RoleDataDBUtil.getInstance(this.mContext).findRoleDataBetweenTimeLess(TABLE_NAME, "weight_time", i, str, str2);
    }

    public ArrayList<RoleDataInfo> findRoleDataDayInMonth(int i) {
        ArrayList<RoleDataInfo> arrayList;
        synchronized (this.mDbUtil) {
            arrayList = new ArrayList<>();
            Cursor query = this.mDbUtil.query("select * from cs_role_data_day where weight_time >= date('now', 'localtime', 'start of month') and role_id=" + i);
            while (query.moveToNext()) {
                RoleDataInfo roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) query.getInt(0));
                roleDataInfo.setWeight(query.getFloat(1));
                roleDataInfo.setWeight_time(query.getString(2));
                roleDataInfo.setBmi(query.getFloat(3));
                roleDataInfo.setAxunge(query.getFloat(4));
                roleDataInfo.setBone(query.getFloat(5));
                roleDataInfo.setMuscle(query.getFloat(6));
                roleDataInfo.setWater(query.getFloat(7));
                roleDataInfo.setMetabolism(query.getFloat(8));
                roleDataInfo.setBody_age(query.getFloat(9));
                roleDataInfo.setViscera(query.getFloat(10));
                roleDataInfo.setAccount_id(query.getInt(11));
                roleDataInfo.setRole_id(query.getInt(12));
                roleDataInfo.setSync_time(query.getString(13));
                arrayList.add(roleDataInfo);
            }
            query.close();
        }
        return arrayList;
    }

    public RoleDataInfo findRoleDataDayById(int i) {
        RoleDataInfo roleDataInfo;
        synchronized (this.mDbUtil) {
            roleDataInfo = null;
            Cursor query = this.mDbUtil.query("select * from cs_role_data_day where role_id=?", new String[]{"" + i});
            while (query.moveToNext()) {
                roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) query.getInt(0));
                roleDataInfo.setWeight(query.getFloat(1));
                roleDataInfo.setWeight_time(query.getString(2));
                roleDataInfo.setBmi(query.getFloat(3));
                roleDataInfo.setAxunge(query.getFloat(4));
                roleDataInfo.setBone(query.getFloat(5));
                roleDataInfo.setMuscle(query.getFloat(6));
                roleDataInfo.setWater(query.getFloat(7));
                roleDataInfo.setMetabolism(query.getFloat(8));
                roleDataInfo.setBody_age(query.getFloat(9));
                roleDataInfo.setViscera(query.getFloat(10));
                roleDataInfo.setAccount_id(query.getInt(11));
                roleDataInfo.setRole_id(query.getInt(12));
                roleDataInfo.setSync_time(query.getString(13));
            }
            query.close();
        }
        return roleDataInfo;
    }

    public RoleDataInfo findRoleDataDay(String str, int i) {
        RoleDataInfo roleDataInfo;
        synchronized (this.mDbUtil) {
            roleDataInfo = null;
            Cursor query = this.mDbUtil.query("select * from cs_role_data_day where weight_time=? and role_id=?", new String[]{str, String.valueOf(i)});
            while (query.moveToNext()) {
                roleDataInfo = new RoleDataInfo();
                roleDataInfo.setId((long) query.getInt(0));
                roleDataInfo.setWeight(query.getFloat(1));
                roleDataInfo.setWeight_time(query.getString(2));
                roleDataInfo.setBmi(query.getFloat(3));
                roleDataInfo.setAxunge(query.getFloat(4));
                roleDataInfo.setBone(query.getFloat(5));
                roleDataInfo.setMuscle(query.getFloat(6));
                roleDataInfo.setWater(query.getFloat(7));
                roleDataInfo.setMetabolism(query.getFloat(8));
                roleDataInfo.setBody_age(query.getFloat(9));
                roleDataInfo.setViscera(query.getFloat(10));
                roleDataInfo.setAccount_id(query.getInt(11));
                roleDataInfo.setRole_id(query.getInt(12));
                roleDataInfo.setSync_time(query.getString(13));
            }
            query.close();
        }
        return roleDataInfo;
    }
}
