package com.chipsea.btcontrol.activity.account;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.activity.family.RoleAddActivity;
import com.chipsea.btcontrol.helper.AlarmBusiness;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.newversion.view.activity.NewMainActivity;
import com.chipsea.code.business.ActivityBusiness;
import com.chipsea.code.business.JsonBusiness;
import com.chipsea.code.business.SyncBusiness;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.json.JsonLoginInfo;
import com.chipsea.view.dialog.LoadDialog;
import com.chipsea.view.edit.CustomEditText;
import com.chipsea.view.text.CustomTextView;
import com.google.gson.Gson;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class LoginActivity extends CommonActivity implements ApiImplListener {
    private HttpsBusiness mApi;
    private DataEngine mDataEngine;
    private LoadDialog mDialog;
    private ViewHolder mViewHolder;
    private String password;

    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        ActivityBusiness.getInstance().addActivity(this);
        setContentSubView(R.layout.activity_login, getResources().getColor(R.color.activityBackground), R.string.logonLogin, 0);
        this.mDataEngine = DataEngine.getInstance(this);
        initView();
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        closeLoadDialog();
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    public void onOtherClick(View view) {
        if (view == this.mViewHolder.login) {
            login();
        } else if (view == this.mViewHolder.register) {
            startActivity(new Intent(this, RegisterActivity.class));
            overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        } else if (view == this.mViewHolder.forgetPasswod) {
            startActivity(new Intent(this, ForgetPwdActivity.class));
            overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        }
    }

    private void login() {
        String obj = this.mViewHolder.phoneNumber.getText().toString();
        if (obj.equals("")) {
            showToast(R.string.rlAccountEmptyTip);
        } else if (!StandardUtil.isEmail(obj)) {
            showToast(R.string.rlPhoneNumberTip);
        } else {
            String obj2 = this.mViewHolder.password.getText().toString();
            this.password = obj2;
            if (obj2.equals("")) {
                showToast(R.string.rlPwdTip);
                return;
            }
            int length = this.password.length();
            if (length > 18 || length < 6) {
                showToast(R.string.rlLengthLimitTip);
                return;
            }
            onLogin(obj, null, null, null, this.password);
            LoadDialog loadDialog = this.mDialog;
            if (loadDialog != null) {
                loadDialog.show();
            }
        }
    }

    private void initView() {
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.phoneNumber = (CustomEditText) findViewById(R.id.login_phone_number);
        this.mViewHolder.password = (CustomEditText) findViewById(R.id.login_password);
        this.mViewHolder.login = (CustomTextView) findViewById(R.id.login);
        this.mViewHolder.register = (CustomTextView) findViewById(R.id.login_register);
        this.mViewHolder.forgetPasswod = (CustomTextView) findViewById(R.id.login_forget_password);
        this.mViewHolder.login.setOnClickListener(this);
        this.mViewHolder.register.setOnClickListener(this);
        this.mViewHolder.forgetPasswod.setOnClickListener(this);
        HttpsBusiness httpsBusiness = new HttpsBusiness(this);
        this.mApi = httpsBusiness;
        httpsBusiness.setApiImplListener(this);
        this.mDialog = LoadDialog.getShowDialog(this);
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onSuccess(Object obj, Type type) {
        if (type == JsonLoginInfo.class) {
            if (obj != null) {
                Gson gson = new Gson();
                JsonLoginInfo jsonLoginInfo = (JsonLoginInfo) gson.fromJson(gson.toJson(obj), (Class<Object>) JsonLoginInfo.class);
                new JsonBusiness(this).onJsonLogin(jsonLoginInfo, this.password);
                SyncBusiness.getInstance(this).syncRoleData(jsonLoginInfo.getRole());
            }
            AlarmBusiness.setAllAlarm(this);
            Intent intent = new Intent();
            if (this.mDataEngine.hasMainRole()) {
                intent.setClass(this, NewMainActivity.class);
            } else {
                intent.setClass(this, RoleAddActivity.class);
            }
            startActivity(intent);
            overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onFailure(String str, int i) {
        showToast(str);
        closeLoadDialog();
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView forgetPasswod;
        CustomTextView login;
        CustomEditText password;
        CustomEditText phoneNumber;
        CustomTextView register;

        private ViewHolder() {
        }
    }

    private void onLogin(String str, String str2, String str3, String str4, String str5) {
        HttpsBusiness httpsBusiness = this.mApi;
        if (httpsBusiness != null) {
            if (str5 != null) {
                str5 = StandardUtil.md5(str5);
            }
            httpsBusiness.login(str, str2, str3, str4, str5, "data");
        }
    }

    private void closeLoadDialog() {
        LoadDialog loadDialog = this.mDialog;
        if (loadDialog != null) {
            loadDialog.dismiss();
            this.mDialog = null;
        }
    }
}
