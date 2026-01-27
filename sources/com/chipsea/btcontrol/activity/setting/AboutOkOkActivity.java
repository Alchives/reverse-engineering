package com.chipsea.btcontrol.activity.setting;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.service.UpdataServer;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.mode.json.JsonAppUpdateInfo;
import com.chipsea.view.dialog.LoadDialog;
import com.chipsea.view.dialog.TipDialog;
import com.chipsea.view.text.CustomTextView;
import com.google.gson.Gson;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class AboutOkOkActivity extends CommonActivity {
    private HttpsBusiness api;
    private CustomTextView check;
    private LoadDialog mLoadDialog;
    private TipDialog mTipDialog;
    private CustomTextView version;

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_about_okok, R.string.settingAboutOkok);
        this.mLoadDialog = LoadDialog.getShowDialog(this);
        HttpsBusiness httpsBusiness = new HttpsBusiness(this);
        this.api = httpsBusiness;
        httpsBusiness.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.activity.setting.AboutOkOkActivity.1
            @Override // com.chipsea.code.listener.ApiImplListener
            public void onSuccess(Object obj, Type type) {
                AboutOkOkActivity.this.closeLoadDialog();
                Gson gson = new Gson();
                final JsonAppUpdateInfo jsonAppUpdateInfo = (JsonAppUpdateInfo) gson.fromJson(gson.toJson(obj), (Class<Object>) JsonAppUpdateInfo.class);
                String str = AboutOkOkActivity.this.getString(R.string.settingAppUpdateTestHas) + jsonAppUpdateInfo.getVersion() + "\n" + AboutOkOkActivity.this.getString(R.string.settingAppUpdateTime) + jsonAppUpdateInfo.getUpgrade_time();
                if (AboutOkOkActivity.this.mTipDialog == null) {
                    AboutOkOkActivity aboutOkOkActivity = AboutOkOkActivity.this;
                    AboutOkOkActivity aboutOkOkActivity2 = AboutOkOkActivity.this;
                    aboutOkOkActivity.mTipDialog = new TipDialog(aboutOkOkActivity2, (int) (((float) ScreenUtils.getScreenWidth(aboutOkOkActivity2)) * 0.8f), -2);
                    AboutOkOkActivity.this.mTipDialog.setText(str);
                }
                AboutOkOkActivity.this.mTipDialog.showDialog();
                AboutOkOkActivity.this.mTipDialog.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.setting.AboutOkOkActivity.1.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        Intent intent = new Intent(AboutOkOkActivity.this, UpdataServer.class);
                        intent.putExtra("titleId", R.string.appName);
                        intent.putExtra(JsonAppUpdateInfo.JSON_APP_UPDATE_FLAG, jsonAppUpdateInfo);
                        AboutOkOkActivity.this.startService(intent);
                    }
                });
            }

            @Override // com.chipsea.code.listener.ApiImplListener
            public void onFailure(String str, int i) {
                AboutOkOkActivity.this.closeLoadDialog();
                AboutOkOkActivity.this.showToast(str);
            }
        });
        CustomTextView customTextView = (CustomTextView) findViewById(R.id.about_okok_version);
        this.version = customTextView;
        customTextView.setText(getString(R.string.settingVersion) + DataEngine.getInstance(this).getVersionName());
        CustomTextView customTextView2 = (CustomTextView) findViewById(R.id.about_check_update);
        this.check = customTextView2;
        customTextView2.setOnClickListener(new View.OnClickListener() { // from class: com.chipsea.btcontrol.activity.setting.AboutOkOkActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AboutOkOkActivity.this.mLoadDialog.show();
                AboutOkOkActivity.this.api.softUpdateCheck("android", DataEngine.getInstance(AboutOkOkActivity.this).getVersionName(), "", Build.VERSION.SDK);
            }
        });
    }

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        closeLoadDialog();
    }

    /* access modifiers changed from: private */
    public void closeLoadDialog() {
        LoadDialog loadDialog = this.mLoadDialog;
        if (loadDialog != null) {
            loadDialog.dismiss();
        }
    }
}
