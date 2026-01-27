package com.chipsea.btcontrol.newversion.utils;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.newversion.intface.LoadDataCallback;
import com.chipsea.btcontrol.newversion.view.widget.InitDataDialog;
import com.chipsea.btlib.util.ThreadUtil;
import com.chipsea.code.business.ApiImpl;
import com.chipsea.code.business.JsonBusiness;
import com.chipsea.code.db.RoleDBUtil;
import com.chipsea.code.db.RoleDataDBUtil;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.NetWorkUtil;
import com.chipsea.mode.AccountInfo;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.mode.SyncDataInfo;
import com.chipsea.mode.json.JsonAccountProfileInfo;
import com.google.gson.Gson;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class DataProcessor {
    private static AccountInfo accountInfo;

    /* loaded from: classes.dex */
    public interface OnDataMatchCallBack {
        void matched(RoleDataInfo roleDataInfo, RoleInfo roleInfo);

        void unMatch(RoleDataInfo roleDataInfo, ArrayList<RoleInfo> arrayList);
    }

    /* loaded from: classes.dex */
    public static class InitLoadData {
        private static final String TAG = "InitLoadData";
        private DataEngine dataEngine;
        private Activity mActivity;
        private LoadDataCallback mCallback;
        private InitDataDialog mDialog;
        private int totalCount = 0;
        private int finished = 0;
        private int errorCount = 0;
        private Handler getHandler = new Handler() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.InitLoadData.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                if (message.what == 1) {
                    InitLoadData.this.finishOne();
                }
            }
        };
        private Handler handler = new Handler(Looper.getMainLooper());

        static /* synthetic */ int access$508(InitLoadData initLoadData) {
            int i = initLoadData.errorCount;
            initLoadData.errorCount = i + 1;
            return i;
        }

        static /* synthetic */ int access$808(InitLoadData initLoadData) {
            int i = initLoadData.finished;
            initLoadData.finished = i + 1;
            return i;
        }

        public InitLoadData(Activity activity) {
            this.mActivity = activity;
        }

        public void loadData(LoadDataCallback loadDataCallback) {
            this.mCallback = loadDataCallback;
            InitDataDialog initDataDialog = new InitDataDialog(this.mActivity);
            this.mDialog = initDataDialog;
            initDataDialog.setPercent(0);
            this.mDialog.show();
            ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.InitLoadData.2
                @Override // java.lang.Runnable
                public void run() {
                    InitLoadData initLoadData = InitLoadData.this;
                    initLoadData.dataEngine = DataEngine.getInstance(initLoadData.mActivity);
                    AccountInfo unused = DataProcessor.accountInfo = InitLoadData.this.dataEngine.getAccount();
                    InitLoadData.this.syncRoleData(InitLoadData.this.dataEngine.findRoleALL(), 1, Long.valueOf(System.currentTimeMillis()));
                }
            });
        }

        public void syncRoleData(List<RoleInfo> list, long j, Long l) {
            if (!(list == null || list.size() == 0)) {
                this.totalCount = list.size();
                for (int i = 0; i < list.size(); i++) {
                    syncRoleData(list.get(i), j, l);
                }
            }
        }

        public void syncRoleData(final RoleInfo roleInfo, final long j, final Long l) {
            ApiImpl apiImpl = new ApiImpl(this.mActivity);
            apiImpl.getRoleData(roleInfo.getId(), 0, j, l.longValue());
            apiImpl.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.InitLoadData.3
                @Override // com.chipsea.code.listener.ApiImplListener
                public void onSuccess(Object obj, Type type) {
                    SyncDataInfo syncDataInfo = InitLoadData.this.dataEngine.getSyncDataInfo((long) roleInfo.getId());
                    if (syncDataInfo == null) {
                        SyncDataInfo syncDataInfo2 = new SyncDataInfo();
                        syncDataInfo2.setAccount_id(roleInfo.getAccount_id());
                        syncDataInfo2.setRole_id((long) roleInfo.getId());
                        syncDataInfo2.setEnd(l.longValue());
                        syncDataInfo2.setStart(j);
                        syncDataInfo2.setLastsync(0);
                        InitLoadData.this.dataEngine.storeSyncDataInfo(syncDataInfo2);
                    } else if (j < syncDataInfo.getStart()) {
                        syncDataInfo.setEnd(l.longValue());
                        syncDataInfo.setStart(j);
                        InitLoadData.this.dataEngine.moditySyncDataInfo(syncDataInfo);
                    }
                    if (obj != null && type == JsonAccountProfileInfo.getType()) {
                        new JsonBusiness(InitLoadData.this.mActivity).onSyncRoleDataInfo(JsonAccountProfileInfo.gson(obj), roleInfo, j, l.longValue(), InitLoadData.this.mActivity, InitLoadData.this.getHandler);
                    }
                }

                @Override // com.chipsea.code.listener.ApiImplListener
                public void onFailure(String str, int i) {
                    InitLoadData.access$508(InitLoadData.this);
                    InitLoadData.this.finishOne();
                }
            });
        }

        /* access modifiers changed from: private */
        public void finishOne() {
            this.handler.post(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.InitLoadData.4
                @Override // java.lang.Runnable
                public void run() {
                    if (InitLoadData.this.errorCount > 0) {
                        InitLoadData.this.mDialog.dismiss();
                        InitLoadData.this.mCallback.onFailure("", 0);
                        return;
                    }
                    InitLoadData.access$808(InitLoadData.this);
                    int i = (int) ((((float) InitLoadData.this.finished) / ((float) InitLoadData.this.totalCount)) * 100.0f);
                    if (InitLoadData.this.finished < InitLoadData.this.totalCount) {
                        InitLoadData.this.mDialog.setPercent(i);
                        return;
                    }
                    InitLoadData.this.mDialog.setPercent(100);
                    Account.getInstance(InitLoadData.this.mActivity).setLoadFinishedAccounts("" + ((long) DataProcessor.accountInfo.getId()));
                    InitLoadData.this.mCallback.onSuccess("Success");
                    InitLoadData.this.mDialog.dismiss();
                }
            });
        }
    }

    /* loaded from: classes.dex */
    public static class AddedWeightData {
        private static final String TAG = "AddedWeightData";

        public static void onDataMatch(final Context context, final RoleDataInfo roleDataInfo, final OnDataMatchCallBack onDataMatchCallBack) {
            ThreadUtil.executeThread(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.AddedWeightData.1
                @Override // java.lang.Runnable
                public void run() {
                    Handler handler = new Handler(Looper.getMainLooper());
                    if (roleDataInfo.getRole_id() != 0) {
                        final RoleInfo findRoleById = RoleDBUtil.getInstance(context).findRoleById((long) roleDataInfo.getAccount_id(), (long) roleDataInfo.getRole_id());
                        if (findRoleById != null) {
                            handler.post(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.AddedWeightData.1.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    if (onDataMatchCallBack != null) {
                                        onDataMatchCallBack.matched(roleDataInfo, findRoleById);
                                    }
                                }
                            });
                            return;
                        }
                        final ArrayList<RoleInfo> findRoleALL = RoleDBUtil.getInstance(context).findRoleALL(DataEngine.getInstance(context).getAccount().getId());
                        handler.post(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.AddedWeightData.1.2
                            @Override // java.lang.Runnable
                            public void run() {
                                onDataMatchCallBack.unMatch(roleDataInfo, findRoleALL);
                            }
                        });
                        return;
                    }
                    final ArrayList<RoleInfo> matchRole = RoleDBUtil.getInstance(context).matchRole(roleDataInfo, context);
                    if (matchRole.size() == 1) {
                        handler.post(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.AddedWeightData.1.3
                            @Override // java.lang.Runnable
                            public void run() {
                                if (onDataMatchCallBack != null) {
                                    onDataMatchCallBack.matched(roleDataInfo, (RoleInfo) matchRole.get(0));
                                }
                            }
                        });
                        return;
                    }
                    if (matchRole.isEmpty()) {
                        matchRole = RoleDBUtil.getInstance(context).findRoleALL(DataEngine.getInstance(context).getAccount().getId());
                    }
                    handler.post(new Runnable() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.AddedWeightData.1.4
                        @Override // java.lang.Runnable
                        public void run() {
                            onDataMatchCallBack.unMatch(roleDataInfo, matchRole);
                        }
                    });
                }
            });
        }

        public static void upLoadData(Context context, RoleDataInfo roleDataInfo) {
            if (DataEngine.getInstance(context).isAccountLogined() && NetWorkUtil.isNetworkConnected(context)) {
                ArrayList arrayList = new ArrayList();
                arrayList.add(roleDataInfo);
                upLoadData(context, arrayList);
            }
        }

        public static void upLoadData(final Context context, ArrayList<RoleDataInfo> arrayList) {
            if (DataEngine.getInstance(context).isAccountLogined()) {
                HttpsBusiness httpsBusiness = new HttpsBusiness(context);
                httpsBusiness.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.newversion.utils.DataProcessor.AddedWeightData.2
                    @Override // com.chipsea.code.listener.ApiImplListener
                    public void onFailure(String str, int i) {
                    }

                    @Override // com.chipsea.code.listener.ApiImplListener
                    public void onSuccess(Object obj, Type type) {
                        RoleDataInfo findRoleDataByRoleIdAndTime;
                        if (obj != null) {
                            Gson gson = new Gson();
                            RoleDataInfo[] roleDataInfoArr = (RoleDataInfo[]) gson.fromJson(gson.toJson(obj), (Class<Object>) RoleDataInfo[].class);
                            if (roleDataInfoArr.length > 0 && (findRoleDataByRoleIdAndTime = RoleDataDBUtil.getInstance(context).findRoleDataByRoleIdAndTime(roleDataInfoArr[0].getRole_id(), roleDataInfoArr[0].getWeight_time())) != null) {
                                findRoleDataByRoleIdAndTime.setId(roleDataInfoArr[0].getId());
                                findRoleDataByRoleIdAndTime.setRole_id(roleDataInfoArr[0].getRole_id());
                                RoleDataDBUtil.getInstance(context).modifyRoleDataByTime(findRoleDataByRoleIdAndTime);
                            }
                        }
                    }
                });
                httpsBusiness.updateRoleData(arrayList);
            }
        }
    }
}
