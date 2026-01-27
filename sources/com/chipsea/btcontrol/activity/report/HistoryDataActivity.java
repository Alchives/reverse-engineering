package com.chipsea.btcontrol.activity.report;

import android.content.Intent;
import android.graphics.Color;
import android.os.Bundle;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.LinearLayoutManager;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.adapter.HistoryDataAdpter;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.newversion.view.widget.UniversalItemDecoration;
import com.chipsea.btlib.util.LogUtil;
import com.chipsea.btlib.util.WeightUnitUtil;
import com.chipsea.code.business.JsonBusiness;
import com.chipsea.code.business.NewGoogleFit;
import com.chipsea.code.db.RoleDataDBUtil;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.NetWorkUtil;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.mode.json.JsonAccountProfileInfo;
import com.chipsea.view.complexlistview.LRecyclerView;
import com.chipsea.view.dialog.STWeightSelectDialog;
import com.chipsea.view.dialog.WeightAddDialog;
import com.chipsea.view.text.CustomTextView;
import com.google.gson.Gson;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class HistoryDataActivity extends CommonActivity implements View.OnClickListener {
    public static final String TAG = "HistoryDataActivity";
    private CustomTextView addBt;
    private ImageView back;
    private LinearLayout emailShare;
    private HistoryDataAdpter historyDataAdpter;
    private HttpsBusiness historyHttp;
    private STWeightSelectDialog mStWeightSelectDialog;
    private WeightAddDialog mWeightAddDialog;
    private NewGoogleFit newGoogleFit;
    private LRecyclerView recyclerView;
    private RoleInfo roleInfo;
    private FrameLayout titleHead;
    private HttpsBusiness upLoadData;
    private int count = 20;
    private boolean isLoading = false;
    LRecyclerView.OnLReclerLoad onLReclerLoad = new LRecyclerView.OnLReclerLoad() { // from class: com.chipsea.btcontrol.activity.report.HistoryDataActivity.3
        @Override // com.chipsea.view.complexlistview.LRecyclerView.OnLReclerLoad
        public void onLoadMore() {
            HistoryDataActivity.this.dataSet();
        }
    };
    ApiImplListener upDateApi = new ApiImplListener() { // from class: com.chipsea.btcontrol.activity.report.HistoryDataActivity.4
        @Override // com.chipsea.code.listener.ApiImplListener
        public void onFailure(String str, int i) {
        }

        @Override // com.chipsea.code.listener.ApiImplListener
        public void onSuccess(Object obj, Type type) {
            RoleDataInfo findRoleDataByRoleIdAndTime;
            if (obj != null) {
                Gson gson = new Gson();
                RoleDataInfo[] roleDataInfoArr = (RoleDataInfo[]) gson.fromJson(gson.toJson(obj), (Class<Object>) RoleDataInfo[].class);
                if (roleDataInfoArr.length > 0 && (findRoleDataByRoleIdAndTime = RoleDataDBUtil.getInstance(HistoryDataActivity.this).findRoleDataByRoleIdAndTime(roleDataInfoArr[0].getRole_id(), roleDataInfoArr[0].getWeight_time())) != null) {
                    findRoleDataByRoleIdAndTime.setId(roleDataInfoArr[0].getId());
                    findRoleDataByRoleIdAndTime.setRole_id(roleDataInfoArr[0].getRole_id());
                    RoleDataDBUtil.getInstance(HistoryDataActivity.this).modifyRoleDataByTime(findRoleDataByRoleIdAndTime);
                }
            }
        }
    };

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_history_data);
        this.addBt = (CustomTextView) findViewById(R.id.history_add);
        this.emailShare = (LinearLayout) findViewById(R.id.histoy_data_email);
        this.back = (ImageView) findViewById(R.id.history_back);
        this.recyclerView = (LRecyclerView) findViewById(R.id.histoy_data_list);
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.history_ll);
        this.titleHead = frameLayout;
        frameLayout.setPadding(0, ScreenUtils.getStatusBarHeight(this), 0, 0);
        this.back.setOnClickListener(this);
        this.emailShare.setOnClickListener(this);
        this.addBt.setOnClickListener(this);
        this.historyHttp = new HttpsBusiness(this);
        this.historyDataAdpter = new HistoryDataAdpter(this, this.recyclerView, null, null, null);
        this.recyclerView.setLayoutManager(new LinearLayoutManager(this, 1, false));
        this.recyclerView.addItemDecoration(new UniversalItemDecoration() { // from class: com.chipsea.btcontrol.activity.report.HistoryDataActivity.1
            @Override // com.chipsea.btcontrol.newversion.view.widget.UniversalItemDecoration
            public UniversalItemDecoration.Decoration getItemOffsets(int i) {
                UniversalItemDecoration.ColorDecoration colorDecoration = new UniversalItemDecoration.ColorDecoration();
                colorDecoration.bottom = 16;
                colorDecoration.decorationColor = Color.parseColor("#F0F0F0");
                return colorDecoration;
            }
        });
        this.recyclerView.addOnLReclerLoad(this.onLReclerLoad);
        this.recyclerView.setAdapter(this.historyDataAdpter);
        this.roleInfo = DataEngine.getInstance(this).getCurRole();
        this.upLoadData = new HttpsBusiness(this);
        dataSet();
        this.newGoogleFit = new NewGoogleFit(this);
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        closeSTWeightAddDialog();
        closeWeightAddDialog();
    }

    /* access modifiers changed from: private */
    public void dataSet() {
        List<RoleDataInfo> data = this.historyDataAdpter.getData();
        String curDateAndTime = TimeUtil.getCurDateAndTime();
        if (data != null && !data.isEmpty()) {
            curDateAndTime = data.get(data.size() - 1).getWeight_time();
        }
        List<RoleDataInfo> findCountDataWithTime = RoleDataDBUtil.getInstance(this).findCountDataWithTime((long) this.roleInfo.getId(), curDateAndTime, this.count);
        if (!findCountDataWithTime.isEmpty() || !NetWorkUtil.isNetworkConnected(this)) {
            this.historyDataAdpter.setData(findCountDataWithTime, false);
        } else {
            requestHttps(curDateAndTime);
        }
    }

    private void requestHttps(String str) {
        if (DataEngine.getInstance(this).isAccountLogined() && !this.isLoading) {
            this.isLoading = true;
            this.historyHttp.getRoleData(this.roleInfo.getId(), this.count, 0, TimeUtil.getTimestamp(str));
            this.historyHttp.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.activity.report.HistoryDataActivity.2
                @Override // com.chipsea.code.listener.ApiImplListener
                public void onSuccess(Object obj, Type type) {
                    HistoryDataActivity.this.isLoading = false;
                    if (obj == null) {
                        HistoryDataActivity.this.recyclerView.setLoadState(1003);
                    } else if (type == JsonAccountProfileInfo.getType()) {
                        ArrayList<RoleDataInfo> mdata = JsonAccountProfileInfo.gson(obj).getMdata();
                        if (mdata.size() <= 0) {
                            HistoryDataActivity.this.recyclerView.setLoadState(1003);
                            return;
                        }
                        HistoryDataActivity.this.recyclerView.setLoadState(1002);
                        HistoryDataActivity.this.historyDataAdpter.setData(mdata, false);
                        new JsonBusiness(HistoryDataActivity.this).onSyncRoleDataInfo((long) HistoryDataActivity.this.roleInfo.getId(), mdata, TimeUtil.getTimestamp(mdata.get(mdata.size() - 1).getWeight_time()));
                        DataEngine.getInstance(HistoryDataActivity.this).parseRoleData(mdata);
                    }
                }

                @Override // com.chipsea.code.listener.ApiImplListener
                public void onFailure(String str2, int i) {
                    HistoryDataActivity.this.isLoading = false;
                    HistoryDataActivity.this.recyclerView.setLoadState(1004);
                }
            });
        }
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity, android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.back) {
            finish();
        } else if (view == this.emailShare) {
            if (!this.historyDataAdpter.getData().isEmpty()) {
            }
        } else if (view == this.addBt) {
            showWeightAddDialog();
        }
    }

    /* access modifiers changed from: private */
    public void onAddWeight(float f, String str, byte b) {
        RoleDataInfo onAddWeight = DataEngine.getInstance(this).onAddWeight(f, str, b, DataEngine.getInstance(this).getCurRole());
        this.historyDataAdpter.updata(onAddWeight);
        if (DataEngine.getInstance(this).isAccountLogined()) {
            updateRoleData(onAddWeight);
        }
    }

    private void updateRoleData(RoleDataInfo roleDataInfo) {
        if (this.roleInfo.getId() == DataEngine.getInstance(this).getMainRole().getId() && DataEngine.getInstance(this).isAccountLogined() && this.newGoogleFit.isGoogleFitEnable()) {
            LogUtil.i(TAG, "++HistoryDataActivity上传到服务器+");
            this.newGoogleFit.buildFitnessBody(roleDataInfo);
        }
        ArrayList<String> arrayList = new ArrayList<>();
        arrayList.add(TimeUtil.dateFormatChange(roleDataInfo.getWeight_time(), TimeUtil.TIME_FORMAT1, "yyyy-MM-dd"));
        DataEngine.getInstance(this).parseLocalRoleData(roleDataInfo.getRole_id(), arrayList);
        ArrayList<RoleDataInfo> arrayList2 = new ArrayList<>();
        arrayList2.add(roleDataInfo);
        this.upLoadData.setApiImplListener(this.upDateApi);
        this.upLoadData.updateRoleData(arrayList2);
    }

    private void showWeightAddDialog() {
        if (PrefsUtil.getInstance(this).getIntWeightUnit() == 1403) {
            closeSTWeightAddDialog();
            STWeightSelectDialog sTWeightSelectDialog = new STWeightSelectDialog(this, "", STWeightSelectDialog.MODE_DYNAMIC_ADD_WEIGHT, DataEngine.getInstance(this).getCurRole());
            this.mStWeightSelectDialog = sTWeightSelectDialog;
            sTWeightSelectDialog.showAtLocation(this.recyclerView, 80, 0, 0);
            this.mStWeightSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.report.HistoryDataActivity.5
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    String str = HistoryDataActivity.this.mStWeightSelectDialog.getStValue() + ":" + ((float) HistoryDataActivity.this.mStWeightSelectDialog.getLbValue());
                    HistoryDataActivity.this.onAddWeight(WeightUnitUtil.ST2KG(str), str, (byte) 25);
                }
            });
            return;
        }
        closeWeightAddDialog();
        WeightAddDialog weightAddDialog = new WeightAddDialog(this, (int) (((float) ScreenUtils.getScreenWidth(this)) * 0.9f), -2);
        this.mWeightAddDialog = weightAddDialog;
        weightAddDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.report.HistoryDataActivity.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HistoryDataActivity historyDataActivity = HistoryDataActivity.this;
                historyDataActivity.onAddWeight(historyDataActivity.mWeightAddDialog.getValue(), HistoryDataActivity.this.mWeightAddDialog.getScaleValue(), HistoryDataActivity.this.mWeightAddDialog.getScaleProperty());
            }
        });
        this.mWeightAddDialog.showDialog();
    }

    private void closeWeightAddDialog() {
        STWeightSelectDialog sTWeightSelectDialog = this.mStWeightSelectDialog;
        if (sTWeightSelectDialog != null) {
            sTWeightSelectDialog.dismiss();
        }
        this.mStWeightSelectDialog = null;
    }

    private void closeSTWeightAddDialog() {
        WeightAddDialog weightAddDialog = this.mWeightAddDialog;
        if (weightAddDialog != null) {
            weightAddDialog.dismiss();
        }
        this.mWeightAddDialog = null;
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i2 != -1) {
            this.newGoogleFit.setGoogleFitEnable(false);
        } else if (i == this.newGoogleFit.GOOGLE_FIT_PERMISSIONS_REQUEST_CODE) {
            this.newGoogleFit.setGoogleFitEnable(true);
        } else {
            this.newGoogleFit.setGoogleFitEnable(false);
        }
    }
}
