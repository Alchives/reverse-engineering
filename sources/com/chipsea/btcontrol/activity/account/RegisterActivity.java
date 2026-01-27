package com.chipsea.btcontrol.activity.account;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.CheckBox;
import android.widget.TextView;
import com.chipsea.btcontrol.DilogClickListener;
import com.chipsea.btcontrol.Privacy_Util;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.activity.setting.LiencesActivity;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.code.business.JsonBusiness;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.json.JsonLoginInfo;
import com.chipsea.view.dialog.LoadDialog;
import com.chipsea.view.edit.CustomEditText;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class RegisterActivity extends CommonActivity implements ApiImplListener, DilogClickListener {
    private String email;
    private HttpsBusiness mApi;
    private LoadDialog mDialog;
    private String mPassword;
    private ViewHolder mViewHolder;
    private Privacy_Util privacy_util;

    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_register, getResources().getColor(R.color.activityBackground), R.string.logonRegister, 0);
        initView();
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    protected void onOtherClick(View view) {
        if (view == this.mViewHolder.register) {
            register();
        } else if (view == this.mViewHolder.yinsiCtv) {
            startActivity(new Intent(this, LiencesActivity.class));
            overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        }
    }

    private void register() {
        String obj = this.mViewHolder.phoneNumber.getText().toString();
        this.email = obj;
        if (obj.equals("")) {
            showToast(R.string.rlAccountEmptyTip);
        } else if (!StandardUtil.isEmail(this.email)) {
            showToast(R.string.rlPhoneNumberTip);
        } else {
            String obj2 = this.mViewHolder.password.getText().toString();
            this.mPassword = obj2;
            if (obj2.equals("")) {
                showToast(R.string.rlPwdEmptyTip);
            } else if (this.mViewHolder.ensurePwd.getText().toString().equals("")) {
                showToast(R.string.rlPwdInputTip);
            } else {
                int length = this.mPassword.length();
                if (length > 18 || length < 6) {
                    showToast(R.string.rlLengthLimitTip);
                } else if (!this.mPassword.equals(this.mViewHolder.ensurePwd.getText().toString())) {
                    showToast(R.string.rlPwdDifferentTip);
                } else {
                    this.mApi.regist(this.email, this.mPassword, null);
                    this.mApi.setApiImplListener(this);
                    this.mDialog.show();
                }
            }
        }
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        closeLoadDailog();
    }

    private void closeLoadDailog() {
        LoadDialog loadDialog = this.mDialog;
        if (loadDialog != null) {
            loadDialog.dismiss();
        }
    }

    private void getVerificationCode() {
        String obj = this.mViewHolder.phoneNumber.getText().toString();
        this.email = obj;
        if (obj.equals("")) {
            showToast(R.string.rlAccountEmptyTip);
        } else if (!StandardUtil.isEmail(this.email)) {
            showToast(R.string.rlPhoneNumberTip);
        } else {
            String obj2 = this.mViewHolder.password.getText().toString();
            this.mPassword = obj2;
            if (obj2.equals("")) {
                showToast(R.string.rlPwdEmptyTip);
                return;
            }
            this.mApi.getVericode(this.email, 0);
            this.mApi.setApiImplListener(this);
        }
    }

    private void initView() {
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.phoneNumber = (CustomEditText) findViewById(R.id.register_phone_number);
        this.mViewHolder.password = (CustomEditText) findViewById(R.id.register_password);
        this.mViewHolder.ensurePwd = (CustomEditText) findViewById(R.id.ensure_password);
        this.mViewHolder.register = (CustomTextView) findViewById(R.id.register);
        this.mViewHolder.privacyCb = (CheckBox) findViewById(R.id.xieyi_cb);
        this.mViewHolder.privacyTv = (TextView) findViewById(R.id.protocol_txt_tv);
        this.mViewHolder.yinsiCtv = (CustomTextView) findViewById(R.id.yinsi_ctv);
        this.mViewHolder.register.setOnClickListener(this);
        this.mApi = new HttpsBusiness(this);
        this.mDialog = LoadDialog.getShowDialog(this);
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onSuccess(Object obj, Type type) {
        closeLoadDailog();
        if (obj != null && type == JsonLoginInfo.getType()) {
            JsonBusiness.getInstance(this).onRegist(obj);
            skip();
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onFailure(String str, int i) {
        showToast(str);
        closeLoadDailog();
    }

    @Override // com.chipsea.btcontrol.DilogClickListener
    public void canle() {
        this.mViewHolder.register.setEnabled(false);
        this.mViewHolder.register.setBackgroundResource(R.drawable.account_no_button_solid_corner_box);
    }

    @Override // com.chipsea.btcontrol.DilogClickListener
    public void sure() {
        this.mViewHolder.register.setEnabled(true);
        this.mViewHolder.register.setBackgroundResource(R.drawable.account_button_solid_corner_box);
    }

    public void toyinsi(View view) {
        startActivity(new Intent(this, LiencesActivity.class));
        overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomEditText ensurePwd;
        CustomEditText password;
        CustomEditText phoneNumber;
        CheckBox privacyCb;
        TextView privacyTv;
        CustomTextView register;
        CustomTextView yinsiCtv;

        private ViewHolder() {
        }
    }

    public void skip() {
        startActivity(new Intent(this, LoginActivity.class));
        overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        finish();
    }
}
