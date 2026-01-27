package com.chipsea.btcontrol.fragment.dynamic;

import android.os.Bundle;
import com.chipsea.btcontrol.helper.RoleDataParser;
import com.chipsea.btcontrol.newversion.view.activity.RepetActivity;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.WeightParamProgressView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class DetailProteinFragment extends DetailFragment {
    private RoleDataInfo dataInfo;
    RepetActivity instance;
    private int leve;
    private RoleInfo roleInfo;
    private float value;

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        RepetActivity repetActivity = (RepetActivity) getActivity();
        this.instance = repetActivity;
        this.dataInfo = repetActivity.getRoleDataInfo();
        this.roleInfo = this.instance.getRoleInfo();
        RoleDataInfo roleDataInfo = this.dataInfo;
        if (roleDataInfo != null) {
            float protein = RoleDataParser.judgeRlAndBw(roleDataInfo) ? RoleDataParser.getProtein(this.dataInfo, this.roleInfo) : this.instance.getAxungeProteinItemInfo().getValue();
            this.value = protein;
            this.leve = StandardUtil.getProteinLevel(protein);
            setDataName(getString(R.string.detailProtein), getString(R.string.reportProteinTip));
            initProgressState();
            if (this.value <= 0.0f) {
                setEmpryView();
            }
        }
    }

    private void initProgressState() {
        WeightParamProgressView progressView = getProgressView();
        progressView.setProgressBackgound(R.mipmap.progress3);
        progressView.setStandardName(R.string.reportLow, R.string.reportStandard, R.string.reportHigh);
        progressView.setPercent("16", "20");
        progressView.setProgress3(this.value, 10.0f, 16.0f, 20.0f, 30.0f);
        progressView.setValueText(getActivity(), 3, this.value, 10.0f, 16.0f, 20.0f, 30.0f, 0.0f, 0.0f);
    }
}
