package com.chipsea.code.business;

import android.content.Context;
import android.os.AsyncTask;
import android.os.Handler;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.mode.AccountInfo;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.mode.SyncDataInfo;
import com.chipsea.mode.json.JsonAccountProfileInfo;
import com.chipsea.mode.json.JsonLoginInfo;
import com.google.gson.Gson;
import java.util.ArrayList;
import java.util.Iterator;

/* loaded from: classes.dex */
public class JsonBusiness {
    private static JsonBusiness instance;
    private DataEngine mDataEngine;
    private int SEND_FNISH = 1;
    private Gson mGson = new Gson();

    public JsonBusiness(Context context) {
        this.mDataEngine = DataEngine.getInstance(context);
    }

    public static JsonBusiness getInstance(Context context) {
        if (instance == null) {
            instance = new JsonBusiness(context.getApplicationContext());
        }
        return instance;
    }

    public void onJsonLogin(JsonLoginInfo jsonLoginInfo, String str) {
        this.mDataEngine.clearTables();
        this.mDataEngine.setRole(new RoleInfo());
        this.mDataEngine.setMainRole(new RoleInfo());
        this.mDataEngine.setRoleData(new RoleDataInfo());
        AccountInfo account = jsonLoginInfo.getAccount();
        account.setPassword(str);
        this.mDataEngine.setAccount(account);
        this.mDataEngine.setWeightUnit(account.getWeight_unit());
        this.mDataEngine.setLengthUnit(account.getLength_unit());
        this.mDataEngine.storeRemindWeightTime(jsonLoginInfo.getRemind(), account.getId());
        ArrayList<RoleInfo> role = jsonLoginInfo.getRole();
        if (role != null && role.size() > 0) {
            this.mDataEngine.setRole(role.get(0));
            this.mDataEngine.setMainRole(role.get(0));
            for (int i = 0; i < role.size(); i++) {
                this.mDataEngine.storeRole(role.get(i));
            }
        }
        if (this.mDataEngine.isLoginFirst()) {
            this.mDataEngine.setAppLogined();
        }
    }

    public void onSyncRoleDataInfo(JsonAccountProfileInfo jsonAccountProfileInfo, long j) {
        RoleDataInfo next;
        if (jsonAccountProfileInfo != null) {
            ArrayList<RoleDataInfo> mdata = jsonAccountProfileInfo.getMdata();
            if (mdata.size() > 0) {
                long role_id = (long) mdata.get(0).getRole_id();
                ArrayList<RoleDataInfo> arrayList = new ArrayList<>();
                Iterator<RoleDataInfo> it = mdata.iterator();
                loop0: while (true) {
                    while (it.hasNext()) {
                        next = it.next();
                        arrayList.add(next);
                        if (role_id != ((long) next.getRole_id())) {
                            break;
                        }
                    }
                    onSyncRoleDataInfo(role_id, arrayList, j);
                    role_id = (long) next.getRole_id();
                    arrayList.clear();
                }
                if (arrayList.size() > 0) {
                    onSyncRoleDataInfo(role_id, arrayList, j);
                }
            }
        }
    }

    public void onSyncRoleDataInfo(long j, ArrayList<RoleDataInfo> arrayList, long j2) {
        SyncDataInfo syncDataInfo = this.mDataEngine.getSyncDataInfo(j);
        if (syncDataInfo != null) {
            syncDataInfo.setStart(j2);
            this.mDataEngine.moditySyncDataInfo(syncDataInfo);
        }
        this.mDataEngine.parseRoleData(arrayList);
    }

    public void onSyncRoleDataInfo(JsonAccountProfileInfo jsonAccountProfileInfo, RoleInfo roleInfo, long j, long j2, Context context, final Handler handler) {
        if (jsonAccountProfileInfo != null) {
            SyncDataInfo syncDataInfo = new SyncDataInfo();
            syncDataInfo.setAccount_id(roleInfo.getAccount_id());
            syncDataInfo.setRole_id((long) roleInfo.getId());
            syncDataInfo.setEnd(j2);
            syncDataInfo.setStart(j);
            syncDataInfo.setLastsync(jsonAccountProfileInfo.getLastsync());
            this.mDataEngine.storeSyncDataInfo(syncDataInfo);
            final ArrayList<RoleDataInfo> mdata = jsonAccountProfileInfo.getMdata();
            if (mdata == null || mdata.size() <= 0) {
                handler.sendEmptyMessage(this.SEND_FNISH);
            } else {
                new AsyncTask<Void, Void, Void>() { // from class: com.chipsea.code.business.JsonBusiness.1
                    /* access modifiers changed from: protected */
                    public Void doInBackground(Void... voidArr) {
                        JsonBusiness.this.mDataEngine.parseRoleData(mdata);
                        return null;
                    }

                    /* access modifiers changed from: protected */
                    public void onPostExecute(Void r2) {
                        handler.sendEmptyMessage(JsonBusiness.this.SEND_FNISH);
                    }
                }.execute(new Void[0]);
            }
        }
    }

    public void onRegist(Object obj) {
        JsonLoginInfo jsonLoginInfo = (JsonLoginInfo) this.mGson.fromJson(this.mGson.toJson(obj), (Class<Object>) JsonLoginInfo.class);
        this.mDataEngine.setRole(new RoleInfo());
        this.mDataEngine.setMainRole(new RoleInfo());
        this.mDataEngine.setRoleData(new RoleDataInfo());
        AccountInfo account = jsonLoginInfo.getAccount();
        this.mDataEngine.setAccount(account);
        this.mDataEngine.setLengthUnit(account.getLength_unit());
        this.mDataEngine.setWeightUnit(account.getWeight_unit());
        this.mDataEngine.storeRemindWeightTime(jsonLoginInfo.getRemind(), account.getId());
    }
}
