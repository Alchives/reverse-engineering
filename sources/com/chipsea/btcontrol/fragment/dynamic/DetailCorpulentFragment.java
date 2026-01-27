package com.chipsea.btcontrol.fragment.dynamic;

import android.os.Bundle;
import com.chipsea.btcontrol.helper.RoleDataParser;
import com.chipsea.btcontrol.newversion.view.activity.RepetActivity;
import com.chipsea.code.algorithm.CsAlgoBuilder;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.WeightParamProgressView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class DetailCorpulentFragment extends DetailFragment {
    private static final String TAG = "DetailCorpulentFragment";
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
        RoleInfo roleInfo = this.instance.getRoleInfo();
        this.roleInfo = roleInfo;
        RoleDataInfo roleDataInfo = this.dataInfo;
        if (roleDataInfo != null) {
            int calHeight = RoleDataParser.getCalHeight(roleInfo, roleDataInfo);
            String calSex = RoleDataParser.getCalSex(this.roleInfo, this.dataInfo);
            int calAge = RoleDataParser.getCalAge(this.roleInfo, this.dataInfo);
            RoleDataInfo roleDataInfo2 = this.dataInfo;
            float calOD = CsAlgoBuilder.calOD(roleDataInfo2, (float) calHeight, roleDataInfo2.getWeight(), (byte) (!calSex.equals("女")), calAge);
            this.value = calOD;
            this.leve = StandardUtil.getCorpulentLevel(calOD);
            setDataName(getString(R.string.detailCorpulent), getString(R.string.reportCorpulentTip));
            initProgressState();
        }
    }

    private void initProgressState() {
        WeightParamProgressView progressView = getProgressView();
        progressView.setProgressBackgound(R.mipmap.progress5);
        progressView.setStandardName(R.string.corState1, R.string.corState2, R.string.corState3, R.string.corState4, R.string.corState5);
        progressView.setPercent("10", "20", "30", "50");
        progressView.setProgress5(this.value, -10.0f, 10.0f, 20.0f, 30.0f, 50.0f, 70.0f);
        progressView.setValueText(this.instance, 5, this.value, -10.0f, 10.0f, 20.0f, 30.0f, 50.0f, 70.0f);
    }
}
