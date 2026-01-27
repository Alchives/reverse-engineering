package com.chipsea.btcontrol.fragment.dynamic;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.chipsea.btcontrol.newversion.utils.FontUtils;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.view.WeightParamProgressView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class DetailFragment extends Fragment {
    private ViewHolder mHolder;

    protected void setTipState(int i, String str) {
    }

    /* loaded from: classes.dex */
    private class ViewHolder {
        TextView detailName;
        TextView detailNameExplain;
        WeightParamProgressView standardProgress;

        private ViewHolder() {
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View inflate = layoutInflater.inflate(R.layout.fragment_detail, viewGroup, false);
        ViewHolder viewHolder = new ViewHolder();
        this.mHolder = viewHolder;
        viewHolder.standardProgress = (WeightParamProgressView) inflate.findViewById(R.id.detail_standard_progress);
        this.mHolder.detailName = (TextView) inflate.findViewById(R.id.detail_name);
        this.mHolder.detailNameExplain = (TextView) inflate.findViewById(R.id.detail_name_explain);
        FontUtils.setTextTypeFace(getActivity(), this.mHolder.detailNameExplain);
        FontUtils.setNumTypeFace(getActivity(), this.mHolder.detailName);
        return inflate;
    }

    public void setEmpryView() {
        this.mHolder.standardProgress.setPosinVisibility(4);
    }

    protected String getUnitWeight(float f, String str, byte b) {
        return StandardUtil.getInstance(getActivity()).getWeightExchangeValue(f, str, b);
    }

    protected String getUnit() {
        return getString(StandardUtil.getInstance(getActivity()).getWeightExchangeUnit());
    }

    protected WeightParamProgressView getProgressView() {
        return this.mHolder.standardProgress;
    }

    protected void setDataName(String str, String str2) {
        this.mHolder.detailName.setText(str);
        this.mHolder.detailNameExplain.setText(str2);
    }
}
