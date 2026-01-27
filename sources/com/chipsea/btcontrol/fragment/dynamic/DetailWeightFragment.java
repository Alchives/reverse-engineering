package com.chipsea.btcontrol.fragment.dynamic;

import android.os.Bundle;
import com.chipsea.btcontrol.newversion.view.activity.RepetActivity;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.WeightParamProgressView;
import com.leaone.btcontrol.main.R;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

/* loaded from: classes.dex */
public class DetailWeightFragment extends DetailFragment {
    private RoleDataInfo dataInfo;
    private RepetActivity instance;
    private int leve;
    private RoleInfo mRoleInfo;
    private StandardUtil mStandardUtil;

    public void toChangeData() {
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        RepetActivity repetActivity = (RepetActivity) getActivity();
        this.instance = repetActivity;
        this.mStandardUtil = StandardUtil.getInstance(repetActivity);
        changeData();
    }

    private void changeData() {
        this.mRoleInfo = this.instance.getRoleInfo();
        RoleDataInfo roleDataInfo = this.instance.getRoleDataInfo();
        this.dataInfo = roleDataInfo;
        if (roleDataInfo != null) {
            this.leve = StandardUtil.getWeightLevel(roleDataInfo, getContext());
            setDataName(getString(R.string.detailWeight), getString(R.string.reportWeightTip));
            WeightParamProgressView progressView = getProgressView();
            progressView.setProgressBackgound(R.mipmap.progress4);
            float[] weightInterval = StandardUtil.getWeightInterval(getActivity(), this.mRoleInfo);
            float f = weightInterval[0];
            float f2 = weightInterval[1];
            float f3 = weightInterval[2];
            float f4 = weightInterval[3];
            float f5 = weightInterval[4];
            progressView.setProgress4(this.dataInfo.getWeight(), f, f2, f3, f4, f5);
            DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
            decimalFormatSymbols.setDecimalSeparator('.');
            new DecimalFormat("##0.0", decimalFormatSymbols);
            progressView.setPercent(this.mStandardUtil.getWeightExchangeValue(f2, "", this.dataInfo.getScaleProperty()), this.mStandardUtil.getWeightExchangeValue(f3, "", this.dataInfo.getScaleProperty()), this.mStandardUtil.getWeightExchangeValue(f4, "", this.dataInfo.getScaleProperty()));
            progressView.setValueText(this.instance, 4, this.dataInfo.getWeight(), f, f2, f3, f4, f5, 0.0f);
        }
    }
}
