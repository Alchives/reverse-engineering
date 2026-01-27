package com.chipsea.btcontrol.activity.family;

import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.chipsea.btcontrol.fragment.role.BirthdayFragment;
import com.chipsea.btcontrol.fragment.role.HeightFragment;
import com.chipsea.btcontrol.fragment.role.NicknameFragment;
import com.chipsea.btcontrol.fragment.role.SexFragment;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.btcontrol.newversion.view.activity.NewMainActivity;
import com.chipsea.btcontrol.newversion.view.fragment.NewDynamicFragment;
import com.chipsea.code.business.ActivityBusiness;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.dialog.LoadDialog;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class RoleAddActivity extends FragmentActivity implements View.OnClickListener, ApiImplListener {
    private Fragment crurrentF;
    private int index;
    private boolean isMatch;
    private HttpsBusiness mApi;
    private FragmentManager mFragmentManager;
    private ArrayList<Fragment> mFragments;
    private ViewHolder mHolder;
    private LoadDialog mLoadDialog;
    private RoleInfo mRoleInfo;
    private byte scaleProperty;
    private String scaleWeight;
    private float weightValue;

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView down;
        CustomTextView up;

        private ViewHolder() {
        }
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_role_add);
        initView();
    }

    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        closeLoadDailog();
    }

    private void initView() {
        ViewHolder viewHolder = new ViewHolder();
        this.mHolder = viewHolder;
        viewHolder.up = (CustomTextView) findViewById(R.id.role_add_up);
        this.mHolder.down = (CustomTextView) findViewById(R.id.role_add_down);
        this.mHolder.up.setOnClickListener(this);
        this.mHolder.down.setOnClickListener(this);
        this.mFragmentManager = getSupportFragmentManager();
        ArrayList<Fragment> arrayList = new ArrayList<>();
        this.mFragments = arrayList;
        arrayList.add(new NicknameFragment());
        this.mFragments.add(new SexFragment());
        this.mFragments.add(new BirthdayFragment());
        this.mFragments.add(new HeightFragment());
        this.crurrentF = this.mFragments.get(this.index);
        FragmentTransaction beginTransaction = this.mFragmentManager.beginTransaction();
        beginTransaction.replace(R.id.role_fragmnet, this.mFragments.get(0));
        beginTransaction.commit();
        HttpsBusiness httpsBusiness = new HttpsBusiness(this);
        this.mApi = httpsBusiness;
        httpsBusiness.setApiImplListener(this);
        this.weightValue = getIntent().getFloatExtra(NewDynamicFragment.FLAG_WEIGHT, 0.0f);
        this.scaleWeight = getIntent().getStringExtra(NewDynamicFragment.FLAG_SCALEWEIGHT);
        this.scaleProperty = getIntent().getByteExtra(NewDynamicFragment.FLAG_SCALEPROPERTY, (byte) 1);
        this.isMatch = getIntent().getBooleanExtra("isMatch", false);
        this.mLoadDialog = LoadDialog.getShowDialog(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.mHolder.up) {
            int i = this.index;
            if (i == 0) {
                finish();
                overridePendingTransition(R.anim.slide_left_in, R.anim.slide_right_out);
            } else if (i >= 1) {
                int i2 = i - 1;
                this.index = i2;
                switchContent(i2, false);
            }
        } else if (view != this.mHolder.down) {
        } else {
            if (this.index < this.mFragments.size() - 1) {
                if (!onFragment(this.index)) {
                    int i3 = this.index + 1;
                    this.index = i3;
                    switchContent(i3, true);
                }
            } else if (this.index == this.mFragments.size() - 1) {
                onFragment(this.index);
                this.mLoadDialog.show();
                this.mApi.createRole(this.mRoleInfo.getNickname(), this.mRoleInfo.getSex(), this.mRoleInfo.getBirthday(), this.mRoleInfo.getHeight());
            }
        }
    }

    private void closeLoadDailog() {
        LoadDialog loadDialog = this.mLoadDialog;
        if (loadDialog != null) {
            loadDialog.dismiss();
        }
    }

    private boolean onFragment(int i) {
        if (this.mRoleInfo == null) {
            this.mRoleInfo = new RoleInfo();
        }
        Fragment fragment = this.mFragments.get(i);
        if (fragment instanceof NicknameFragment) {
            String obj = NicknameFragment.getNickName().toString();
            if (obj.trim().length() == 0) {
                showToast(R.string.nameCannotBeNull);
                return true;
            } else if (obj.trim().equals("") || !StandardUtil.isNameOk(obj)) {
                showToast(R.string.nameReinput);
                return true;
            } else if (obj.trim().equals("") || StandardUtil.isTextLengthLimitOver(obj, 16)) {
                showToast(R.string.nameLengthOver);
                return true;
            } else {
                this.mRoleInfo.setNickname(obj);
                return false;
            }
        } else if (fragment instanceof SexFragment) {
            if (SexFragment.sex == 1) {
                this.mRoleInfo.setSex("男");
                return false;
            }
            this.mRoleInfo.setSex("女");
            return false;
        } else if (fragment instanceof BirthdayFragment) {
            this.mRoleInfo.setBirthday(BirthdayFragment.getDate());
            return false;
        } else if (!(fragment instanceof HeightFragment)) {
            return false;
        } else {
            if (PrefsUtil.getInstance(this).getIntLengthUnit() == 1401) {
                this.mRoleInfo.setHeight(HeightFragment.getModeInch(this));
                return false;
            }
            this.mRoleInfo.setHeight(HeightFragment.getModeMitr());
            return false;
        }
    }

    private void showToast(String str) {
        Toast.makeText(this, str, 0).show();
    }

    private void showToast(int i) {
        Toast.makeText(this, i, 0).show();
    }

    private void switchContent(int i, boolean z) {
        Fragment fragment = this.mFragments.get(i);
        if (fragment != null) {
            FragmentTransaction beginTransaction = this.mFragmentManager.beginTransaction();
            if (z) {
                beginTransaction.setCustomAnimations(R.anim.role_slide_right_in, R.anim.role_slide_left_out);
            } else {
                beginTransaction.setCustomAnimations(R.anim.role_slide_left_in, R.anim.role_slide_right_out);
            }
            if (!fragment.isAdded()) {
                beginTransaction.hide(this.crurrentF).add(R.id.role_fragmnet, fragment).commit();
            } else {
                beginTransaction.hide(this.crurrentF).show(fragment).commit();
            }
            this.crurrentF = fragment;
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onSuccess(Object obj, Type type) {
        closeLoadDailog();
        if (obj != null) {
            DataEngine instance = DataEngine.getInstance(this);
            this.mRoleInfo.setAccount_id(instance.getAccount().getId());
            this.mRoleInfo.setId((int) Float.parseFloat(obj.toString()));
            this.mRoleInfo.setCreate_time(TimeUtil.getCurDateAndTime());
            instance.storeRole(this.mRoleInfo);
            if (!instance.hasMainRole()) {
                instance.setRole(this.mRoleInfo);
                instance.setMainRole(this.mRoleInfo);
                startActivity(new Intent(this, NewMainActivity.class));
                ActivityBusiness.getInstance().finishAllActivity();
            } else if (this.weightValue != 0.0f) {
                instance.setRole(this.mRoleInfo);
                RoleDataInfo onAddWeight = instance.onAddWeight(this.weightValue, this.scaleWeight, this.scaleProperty, this.mRoleInfo);
                Intent intent = new Intent();
                intent.putExtra(NewDynamicFragment.FLAG_WEIGHT, onAddWeight);
                setResult(-1, intent);
            } else if (this.isMatch) {
                Intent intent2 = new Intent();
                intent2.putExtra(RoleInfo.ROLE_KEY, this.mRoleInfo);
                setResult(-1, intent2);
            }
            finish();
            overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        }
    }

    @Override // com.chipsea.code.listener.ApiImplListener
    public void onFailure(String str, int i) {
        showToast(str);
        closeLoadDailog();
    }
}
