package com.chipsea.btcontrol.fragment.dynamic;

import android.os.Bundle;
import androidx.core.view.PointerIconCompat;
import com.chipsea.btcontrol.newversion.view.activity.RepetActivity;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.code.util.TimeUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.WeightParamProgressView;
import com.google.android.gms.common.ConnectionResult;
import com.leaone.btcontrol.main.R;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

/* loaded from: classes.dex */
public class DetailMetabolismFragment extends DetailFragment {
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
            this.leve = StandardUtil.getMetabolismLevel(roleInfo, roleDataInfo);
            setDataName(getString(R.string.detailMetabolism), getString(R.string.reportMetabolismTip));
            initProgressState();
            if (this.dataInfo.getMetabolism() <= 0.0f) {
                setEmpryView();
            }
        }
    }

    private void initProgressState() {
        WeightParamProgressView progressView = getProgressView();
        progressView.setProgressBackgound(R.mipmap.progress3);
        progressView.setStandardName(R.string.reportLow, R.string.reportStandard, R.string.reportHigh);
        int ageThroughBirthday = TimeUtil.getAgeThroughBirthday(this.roleInfo.getBirthday());
        if (this.roleInfo.getSex().equals("男")) {
            if (ageThroughBirthday <= 2) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 700);
            } else if (ageThroughBirthday <= 5) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 900);
            } else if (ageThroughBirthday <= 8) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1090);
            } else if (ageThroughBirthday <= 11) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1290);
            } else if (ageThroughBirthday <= 14) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1480);
            } else if (ageThroughBirthday <= 17) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1610);
            } else if (ageThroughBirthday <= 29) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1550);
            } else if (ageThroughBirthday <= 49) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), ConnectionResult.DRIVE_EXTERNAL_STORAGE_REQUIRED);
            } else if (ageThroughBirthday <= 69) {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1350);
            } else {
                setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1220);
            }
        } else if (ageThroughBirthday <= 2) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 700);
        } else if (ageThroughBirthday <= 5) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 860);
        } else if (ageThroughBirthday <= 8) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1000);
        } else if (ageThroughBirthday <= 11) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1180);
        } else if (ageThroughBirthday <= 14) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1340);
        } else if (ageThroughBirthday <= 17) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1300);
        } else if (ageThroughBirthday <= 29) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1210);
        } else if (ageThroughBirthday <= 49) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1170);
        } else if (ageThroughBirthday <= 69) {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), 1110);
        } else {
            setMetabolismprogress(progressView, this.dataInfo.getMetabolism(), PointerIconCompat.TYPE_ALIAS);
        }
    }

    private void setMetabolismprogress(WeightParamProgressView weightParamProgressView, float f, int i) {
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        DecimalFormat decimalFormat = new DecimalFormat("##0.0", decimalFormatSymbols);
        float f2 = (float) i;
        float f3 = 0.8f * f2;
        float f4 = f2 * 0.95f;
        float f5 = f2 * 1.05f;
        float f6 = f2 * 1.2f;
        weightParamProgressView.setProgress3(f, f3, f4, f5, f6);
        weightParamProgressView.setPercent(decimalFormat.format((double) f4), decimalFormat.format((double) f5));
        weightParamProgressView.setValueText(getActivity(), 3, this.dataInfo.getMetabolism(), f3, f4, f5, f6, 0.0f, 0.0f);
    }
}
