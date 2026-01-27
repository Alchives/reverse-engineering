package com.chipsea.btcontrol.fragment.dynamic;

import android.os.Bundle;
import com.chipsea.btcontrol.newversion.view.activity.RepetActivity;
import com.chipsea.code.util.LanguageUIUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.WeightParamProgressView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class DetailBoneFragment extends DetailFragment {
    private RoleDataInfo dataInfo;
    private int leve;
    private RoleInfo roleInfo;

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        RepetActivity repetActivity = (RepetActivity) getActivity();
        this.dataInfo = repetActivity.getRoleDataInfo();
        RoleInfo roleInfo = repetActivity.getRoleInfo();
        this.roleInfo = roleInfo;
        RoleDataInfo roleDataInfo = this.dataInfo;
        if (roleDataInfo != null) {
            this.leve = StandardUtil.getBoneLevel(roleInfo, roleDataInfo);
            setDataName(getString(R.string.detailBone), getString(R.string.reportBoneTip));
            initProgressState();
            if (this.dataInfo.getBone() <= 0.0f) {
                setEmpryView();
            }
        }
    }

    private void initProgressState() {
        WeightParamProgressView progressView = getProgressView();
        progressView.setProgressBackgound(R.mipmap.progress3);
        String sex = this.roleInfo.getSex();
        int ageThroughBirthday = TimeUtil.getAgeThroughBirthday(this.roleInfo.getBirthday());
        float bone = this.dataInfo.getBone();
        if (sex.equals("男")) {
            if (ageThroughBirthday <= 54) {
                setMetabolismprogress(progressView, bone, 2.4f);
            } else if (ageThroughBirthday < 75) {
                setMetabolismprogress(progressView, bone, 2.8f);
            } else if (ageThroughBirthday >= 75) {
                setMetabolismprogress(progressView, bone, 3.1f);
            }
        } else if (sex.equals("女")) {
            if (ageThroughBirthday <= 39) {
                setMetabolismprogress(progressView, bone, 1.7f);
            } else if (ageThroughBirthday <= 60) {
                setMetabolismprogress(progressView, bone, 2.1f);
            } else if (ageThroughBirthday > 60) {
                setMetabolismprogress(progressView, bone, 2.4f);
            }
        }
        progressView.setStandardName(R.string.reportLow, R.string.reportStandard, LanguageUIUtil.getInstance(getActivity()).isChinese() ? R.string.nice_tips : R.string.reportHigh);
    }

    private void setMetabolismprogress(WeightParamProgressView weightParamProgressView, float f, float f2) {
        float f3 = f2 * 1.3f;
        float f4 = 0.7f * f2;
        float f5 = f2 * 0.9f;
        float f6 = f2 * 1.1f;
        weightParamProgressView.setProgress3(f, f4, f5, f6, f3);
        weightParamProgressView.setPercent(getUnitWeight(f5, "", (byte) 1), getUnitWeight(f6, "", (byte) 1));
        weightParamProgressView.setValueText(getActivity(), 3, f, f4, f5, f6, f3, 0.0f, 0.0f);
    }
}
