package com.chipsea.btcontrol.activity.setting;

import android.os.Bundle;
import android.view.View;
import android.widget.LinearLayout;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.mode.AccountInfo;
import com.chipsea.view.dialog.PwdChangDialog;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class AccountActivity extends CommonActivity {
    private static final String TAG = "AccountActivity";
    private AccountInfo mAccount;
    private DataEngine mDataEngine;
    private ViewHolder mViewHolder;

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView account;
        LinearLayout changePwdButotn;

        private ViewHolder() {
        }
    }

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_account, R.string.settingAccount);
        initView();
    }

    private void initView() {
        this.mDataEngine = DataEngine.getInstance(this);
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.account = (CustomTextView) findViewById(R.id.account_value);
        this.mViewHolder.changePwdButotn = (LinearLayout) findViewById(R.id.account_pw_button);
        this.mViewHolder.changePwdButotn.setOnClickListener(this);
        this.mAccount = this.mDataEngine.getAccount();
        this.mViewHolder.account.setText(this.mAccount.getEmail());
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    protected void onOtherClick(View view) {
        if (view == this.mViewHolder.changePwdButotn) {
            new PwdChangDialog(this, this.mAccount.getEmail(), (int) (((float) this.mViewHolder.changePwdButotn.getWidth()) * 0.9f), -2).showDialog();
        }
    }
}
