package com.chipsea.btcontrol.upscale;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.newversion.config.Config;
import com.chipsea.btcontrol.upscale.base.CommonNoBarActivity;
import com.chipsea.btlib.util.WeightUnitUtil;
import com.chipsea.code.business.NewGoogleFit;
import com.chipsea.code.db.RoleDataDBUtil;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.listener.OnGridItemClicklisenter;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.dialog.RoleGridDialog;
import com.chipsea.view.dialog.STWeightSelectDialog;
import com.chipsea.view.dialog.WeightAddDialog;
import com.google.gson.Gson;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class UpScaleFirstActivity extends CommonNoBarActivity {
    private static final String TAG = "UpScaleFirstActivity";
    public static final String UP_SCALE = "upScale";
    TextView addFacility;
    private LinearLayout connectLl;
    private RoleGridDialog mRoleGridDialog;
    private byte mScaleProperty;
    private STWeightSelectDialog mStWeightSelectDialog;
    private String mValue;
    private float mWeight;
    private WeightAddDialog mWeightAddDialog;
    private NewGoogleFit newGoogleFit;
    OnGridItemClicklisenter roleSelectlisenter = new OnGridItemClicklisenter() { // from class: com.chipsea.btcontrol.upscale.UpScaleFirstActivity.3
        @Override // com.chipsea.code.listener.OnGridItemClicklisenter
        public void onItemClick(RoleInfo roleInfo, int i) {
            RoleDataInfo onAddWeight = DataEngine.getInstance(UpScaleFirstActivity.this).onAddWeight(UpScaleFirstActivity.this.mWeight, UpScaleFirstActivity.this.mValue, UpScaleFirstActivity.this.mScaleProperty, roleInfo);
            DataEngine.getInstance(UpScaleFirstActivity.this).setRole(roleInfo);
            Intent intent = new Intent();
            intent.setAction(Config.ACTION_DATA_FINSH);
            intent.putExtra(Config.CURE_INFO, roleInfo);
            LocalBroadcastManager.getInstance(UpScaleFirstActivity.this).sendBroadcast(intent);
            UpScaleFirstActivity.this.finish();
            UpScaleFirstActivity.this.updateRoleData(onAddWeight);
        }
    };
    ApiImplListener upDateApi = new ApiImplListener() { // from class: com.chipsea.btcontrol.upscale.UpScaleFirstActivity.4
        @Override // com.chipsea.code.listener.ApiImplListener
        public void onFailure(String str, int i) {
        }

        @Override // com.chipsea.code.listener.ApiImplListener
        public void onSuccess(Object obj, Type type) {
            RoleDataInfo findRoleDataByRoleIdAndTime;
            if (obj != null) {
                Gson gson = new Gson();
                RoleDataInfo[] roleDataInfoArr = (RoleDataInfo[]) gson.fromJson(gson.toJson(obj), (Class<Object>) RoleDataInfo[].class);
                if (roleDataInfoArr.length > 0 && (findRoleDataByRoleIdAndTime = RoleDataDBUtil.getInstance(UpScaleFirstActivity.this).findRoleDataByRoleIdAndTime(roleDataInfoArr[0].getRole_id(), roleDataInfoArr[0].getWeight_time())) != null) {
                    findRoleDataByRoleIdAndTime.setId(roleDataInfoArr[0].getId());
                    findRoleDataByRoleIdAndTime.setRole_id(roleDataInfoArr[0].getRole_id());
                    RoleDataDBUtil.getInstance(UpScaleFirstActivity.this).modifyRoleDataByTime(findRoleDataByRoleIdAndTime);
                }
            }
        }
    };
    private HttpsBusiness upLoadData;

    @Override // com.chipsea.btcontrol.upscale.base.CommonNoBarActivity, com.chipsea.btcontrol.upscale.base.SimpleActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_up_scale_firest);
        setHandBtoVisibity(8);
        setBaseLlBg(R.color.activityBackground);
        initViews();
        this.addFacility.setOnClickListener(this);
    }

    private void initViews() {
        this.addFacility = (TextView) findViewById(R.id.addFacility);
        this.connectLl = (LinearLayout) findViewById(R.id.connect_ll);
        this.upLoadData = new HttpsBusiness(this);
        this.newGoogleFit = new NewGoogleFit(this);
    }

    @Override // com.chipsea.btcontrol.upscale.base.CommonNoBarActivity
    protected void onOtherClick(View view) {
        super.onOtherClick(view);
        Intent intent = new Intent(this, BoundDeviceActivity.class);
        intent.putExtra("upScale", true);
        startActivity(intent);
        finish();
    }

    @Override // com.chipsea.btcontrol.upscale.base.CommonNoBarActivity
    protected void onHandClick(View view) {
        super.onHandClick(view);
        showWeightAddDialog();
    }

    private void showWeightAddDialog() {
        if (PrefsUtil.getInstance(this).getIntWeightUnit() == 1403) {
            closeSTWeightAddDialog();
            STWeightSelectDialog sTWeightSelectDialog = new STWeightSelectDialog(this, "", STWeightSelectDialog.MODE_DYNAMIC_ADD_WEIGHT, DataEngine.getInstance(this).getCurRole());
            this.mStWeightSelectDialog = sTWeightSelectDialog;
            sTWeightSelectDialog.showAtLocation(this.connectLl, 80, 0, 0);
            this.mStWeightSelectDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.upscale.UpScaleFirstActivity.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    String str = UpScaleFirstActivity.this.mStWeightSelectDialog.getStValue() + ":" + ((float) UpScaleFirstActivity.this.mStWeightSelectDialog.getLbValue());
                    UpScaleFirstActivity.this.mWeight = WeightUnitUtil.ST2KG(str);
                    UpScaleFirstActivity.this.mValue = str;
                    UpScaleFirstActivity.this.mScaleProperty = (byte) 25;
                    UpScaleFirstActivity.this.showRoleDialog();
                }
            });
            return;
        }
        closeWeightAddDialog();
        WeightAddDialog weightAddDialog = new WeightAddDialog(this, (int) (((float) ScreenUtils.getScreenWidth(this)) * 0.9f), -2);
        this.mWeightAddDialog = weightAddDialog;
        weightAddDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.upscale.UpScaleFirstActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                UpScaleFirstActivity upScaleFirstActivity = UpScaleFirstActivity.this;
                upScaleFirstActivity.mWeight = upScaleFirstActivity.mWeightAddDialog.getValue();
                UpScaleFirstActivity upScaleFirstActivity2 = UpScaleFirstActivity.this;
                upScaleFirstActivity2.mValue = upScaleFirstActivity2.mWeightAddDialog.getScaleValue();
                UpScaleFirstActivity upScaleFirstActivity3 = UpScaleFirstActivity.this;
                upScaleFirstActivity3.mScaleProperty = upScaleFirstActivity3.mWeightAddDialog.getScaleProperty();
                UpScaleFirstActivity.this.showRoleDialog();
            }
        });
        this.mWeightAddDialog.showDialog();
    }

    private void closeSTWeightAddDialog() {
        WeightAddDialog weightAddDialog = this.mWeightAddDialog;
        if (weightAddDialog != null) {
            weightAddDialog.dismiss();
        }
        this.mWeightAddDialog = null;
    }

    private void closeWeightAddDialog() {
        STWeightSelectDialog sTWeightSelectDialog = this.mStWeightSelectDialog;
        if (sTWeightSelectDialog != null) {
            sTWeightSelectDialog.dismiss();
        }
        this.mStWeightSelectDialog = null;
    }

    private void closeRoleDialog() {
        RoleGridDialog roleGridDialog = this.mRoleGridDialog;
        if (roleGridDialog != null) {
            roleGridDialog.dismiss();
        }
        this.mRoleGridDialog = null;
    }

    /* access modifiers changed from: private */
    public void showRoleDialog() {
        closeRoleDialog();
        RoleGridDialog roleGridDialog = new RoleGridDialog(this, DataEngine.getInstance(this).findRoleALL(), (int) (((float) ScreenUtils.getScreenWidth(this)) * 0.9f), -2);
        this.mRoleGridDialog = roleGridDialog;
        roleGridDialog.setOnGridItemClicklisenter(this.roleSelectlisenter);
        this.mRoleGridDialog.showDialog();
    }

    /* access modifiers changed from: private */
    public void updateRoleData(RoleDataInfo roleDataInfo) {
        if (roleDataInfo.getId() == ((long) DataEngine.getInstance(this).getMainRole().getId()) && DataEngine.getInstance(this).isAccountLogined() && this.newGoogleFit.isGoogleFitEnable()) {
            LogUtil.i(TAG, "++UpScaleFirstActivity上传到服务器+");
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
