package com.chipsea.btcontrol.activity.account;

import android.os.Bundle;
import android.view.View;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.code.business.VerifyCodeBusiness;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.AccountInfo;
import com.chipsea.view.edit.CustomEditText;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class ForgetPwdActivity extends CommonActivity implements View.OnClickListener, ApiImplListener {
    private String email;
    private ForgetPwdActivity instance;
    private HttpsBusiness mApi;
    private ViewHolder mViewHolder;
    private String newPassword;

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_forget_pwd, getResources().getColor(R.color.activityBackground), R.string.forgetPassword, 0);
        this.instance = this;
        initView();
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    public void onOtherClick(View view) {
        if (view == this.mViewHolder.getVerificationCode) {
            getVerificationCode();
        } else if (view == this.mViewHolder.submit) {
            submit();
        }
    }

    private void submit() {
        String obj = this.mViewHolder.phoneNumber.getText().toString();
        this.email = obj;
        if (obj.equals("")) {
            showToast(R.string.rlAccountEmptyTip);
            return;
        }
        String obj2 = this.mViewHolder.password.getText().toString();
        this.newPassword = obj2;
        if (obj2.equals("")) {
            showToast(R.string.rlPwdEmptyTip);
            return;
        }
        String obj3 = this.mViewHolder.surePassword.getText().toString();
        if (obj3.equals("")) {
            showToast(R.string.rlPwdInputTip);
            return;
        }
        int length = obj3.length();
        if (length > 18 || length < 6) {
            showToast(R.string.rlLengthLimitTip);
        } else if (!this.newPassword.equals(obj3)) {
            showToast(R.string.rlPwdDifferentTip);
        } else {
            String obj4 = this.mViewHolder.verificationCode.getText().toString();
            if (obj4 == null) {
                showToast(R.string.rlVerificationCodeTip);
            } else {
                this.mApi.passwordReset(this.email, this.newPassword, obj4);
            }
        }
    }

    private void getVerificationCode() {
        String obj = this.mViewHolder.phoneNumber.getText().toString();
        this.email = obj;
        if (obj.equals("")) {
            showToast(R.string.rlAccountEmptyTip);
        } else if (!StandardUtil.isEmail(this.email)) {
            showToast(R.string.rlPhoneNumberTip);
        } else if (this.mViewHolder.password.getText().toString().equals("")) {
            showToast(R.string.rlPwdEmptyTip);
        } else {
            this.mApi.getVericode(this.email, 1);
        }
    }

    private void initView() {
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.phoneNumber = (CustomEditText) findViewById(R.id.forget_phone_number);
        this.mViewHolder.password = (CustomEditText) findViewById(R.id.forget_new_password);
        this.mViewHolder.surePassword = (CustomEditText) findViewById(R.id.forget_sure_new_password);
        this.mViewHolder.verificationCode = (CustomEditText) findViewById(R.id.forget_verification);
        this.mViewHolder.getVerificationCode = (CustomTextView) findViewById(R.id.forget_get_verification);
        this.mViewHolder.submit = (CustomTextView) findViewById(R.id.forget_pwd_Submit);
        this.mViewHolder.getVerificationCode.setOnClickListener(this.instance);
        this.mViewHolder.submit.setOnClickListener(this.instance);
        HttpsBusiness httpsBusiness = new HttpsBusiness(this);
        this.mApi = httpsBusiness;
        httpsBusiness.setApiImplListener(this);
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onSuccess(Object obj, Type type) {
        if (type == null) {
            this.mViewHolder.getVerificationCode.setClickable(false);
            this.mViewHolder.getVerificationCode.setText("180");
            new VerifyCodeBusiness(this.instance, this.mViewHolder.getVerificationCode).startTimer();
            return;
        }
        AccountInfo account = DataEngine.getInstance(this).getAccount();
        account.setPassword(this.newPassword);
        DataEngine.getInstance(this).setAccount(account);
        account.setPassword(this.newPassword);
        DataEngine.getInstance(this).setAccount(account);
        finish();
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onFailure(String str, int i) {
        showToast(str);
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView getVerificationCode;
        CustomEditText password;
        CustomEditText phoneNumber;
        CustomTextView submit;
        CustomEditText surePassword;
        CustomEditText verificationCode;

        private ViewHolder() {
        }
    }
}
