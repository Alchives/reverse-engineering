package com.chipsea.view.dialog;

import android.app.Dialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.chipsea.btlib.util.WeightUnitUtil;
import com.chipsea.code.db.RoleDataDBUtil;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.StandardUtil;
import com.chipsea.mode.RoleDataInfo;
import com.chipsea.view.ruler.RulerWheel;
import com.chipsea.view.text.CustomTextView;
import com.google.android.gms.auth.api.credentials.CredentialsApi;
import com.leaone.btcontrol.view_library.R;
import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

/* loaded from: classes.dex */
public class WeightAddDialog extends BaseDialog implements View.OnClickListener, RulerWheel.OnWheelScrollListener {
    private ViewHolder mViewHolder;
    private byte scaleProperty;
    private String scaleValue;
    private float value;

    @Override // com.chipsea.view.ruler.RulerWheel.OnWheelScrollListener
    public void onScrollingFinished(RulerWheel rulerWheel) {
    }

    @Override // com.chipsea.view.ruler.RulerWheel.OnWheelScrollListener
    public void onScrollingStarted(RulerWheel rulerWheel) {
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView addUnit;
        ImageView cancel;
        RulerWheel rulerWheel;
        ImageView sure;
        CustomTextView value;

        private ViewHolder() {
        }
    }

    public WeightAddDialog(Context context, int i, int i2) {
        super(context);
        this.dialog = new Dialog(context, R.style.dialog_style);
        View inflate = LayoutInflater.from(context).inflate(R.layout.item_weight_add, (ViewGroup) null);
        this.dialog.addContentView(inflate, new LinearLayout.LayoutParams(i, i2));
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.addUnit = (CustomTextView) inflate.findViewById(R.id.add_weight_ruler_unit);
        this.mViewHolder.value = (CustomTextView) inflate.findViewById(R.id.add_weight_ruler_value);
        this.mViewHolder.cancel = (ImageView) inflate.findViewById(R.id.add_weight_cancel);
        this.mViewHolder.sure = (ImageView) inflate.findViewById(R.id.add_sure);
        this.mViewHolder.rulerWheel = (RulerWheel) inflate.findViewById(R.id.add_weight_ruler);
        this.mViewHolder.cancel.setOnClickListener(this);
        this.mViewHolder.sure.setOnClickListener(this);
        this.mViewHolder.rulerWheel.setScrollingListener(this);
        initValue();
    }

    private void initValue() {
        float f;
        int i;
        DecimalFormatSymbols decimalFormatSymbols = new DecimalFormatSymbols();
        decimalFormatSymbols.setDecimalSeparator('.');
        DecimalFormat decimalFormat = new DecimalFormat("##0.0", decimalFormatSymbols);
        int intWeightUnit = PrefsUtil.getInstance(this.context).getIntWeightUnit();
        RoleDataInfo findLastRoleDataByRoleId = RoleDataDBUtil.getInstance(this.context).findLastRoleDataByRoleId(DataEngine.getInstance(this.context).getCurRole().getId());
        if (findLastRoleDataByRoleId != null) {
            f = (float) ((int) (findLastRoleDataByRoleId.getWeight() * 10.0f));
        } else {
            f = DataEngine.getInstance(this.context).getCurRole().getSex().equals("男") ? 600.0f : 500.0f;
        }
        if (intWeightUnit == 1402) {
            i = 4000;
            f *= 2.0f;
        } else if (intWeightUnit == 1401) {
            i = 4500;
            f = StandardUtil.getInstance(this.context).getExchangeWeight(f, "KG", "LB");
        } else {
            i = CredentialsApi.CREDENTIAL_PICKER_REQUEST_CODE;
        }
        this.mViewHolder.addUnit.setText(String.format(this.context.getString(R.string.roleDataAdd), this.context.getString(StandardUtil.getInstance(this.context).getWeightExchangeUnit())));
        this.mViewHolder.rulerWheel.setValue(Math.round(f), i);
        this.mViewHolder.value.setText(decimalFormat.format((double) (f / 10.0f)) + "");
    }

    @Override // com.chipsea.view.dialog.BaseDialog
    public void dismiss() {
        if (this.dialog != null) {
            this.dialog.dismiss();
        }
    }

    public float getValue() {
        return this.value;
    }

    public byte getScaleProperty() {
        return this.scaleProperty;
    }

    public String getScaleValue() {
        return this.scaleValue;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.mViewHolder.sure) {
            int intWeightUnit = PrefsUtil.getInstance(this.context).getIntWeightUnit();
            this.value = Float.valueOf(this.mViewHolder.value.getText() == null ? "0" : this.mViewHolder.value.getText().toString()).floatValue();
            this.scaleProperty = 1;
            this.scaleValue = "" + this.value;
            if (intWeightUnit == 1402) {
                this.value = WeightUnitUtil.JIN2KG(this.value);
                this.scaleProperty = 9;
            } else if (intWeightUnit == 1401) {
                this.value = WeightUnitUtil.LB2KG(this.value);
                this.scaleProperty = 17;
            }
            if (this.l != null) {
                this.l.onClick(view);
            }
        }
        dismiss();
    }

    @Override // com.chipsea.view.ruler.RulerWheel.OnWheelScrollListener
    public void onChanged(RulerWheel rulerWheel, int i, int i2) {
        this.mViewHolder.value.setText(String.valueOf(((float) i2) / 10.0f));
    }

    @Override // com.chipsea.view.dialog.BaseDialog
    public void showDialog() {
        if (this.dialog != null) {
            this.dialog.show();
        }
    }
}
