package com.chipsea.btcontrol.adapter;

import android.content.Context;
import android.graphics.Color;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.LinearLayout;
import com.chipsea.btcontrol.newversion.utils.FontUtils;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.OnChangedListener;
import com.chipsea.code.util.DataCleanManager;
import com.chipsea.view.button.SwitchButton;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class SettingAdapter extends BaseAdapter implements View.OnClickListener {
    private CustomTextView button;
    private OnChangedListener changedListener;
    private View.OnClickListener l;
    private Context mContext;
    private LayoutInflater mInflater;
    private List<Integer> settingDrawble;
    private List<Integer> settingName;
    private ViewHolder viewHolder;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public SettingAdapter(Context context) {
        this.mInflater = LayoutInflater.from(context);
        this.mContext = context;
        initList();
    }

    private void initList() {
        ArrayList arrayList = new ArrayList();
        this.settingName = arrayList;
        arrayList.add(Integer.valueOf(R.string.settingDevice));
        this.settingName.add(Integer.valueOf(R.string.settingAccount));
        this.settingName.add(Integer.valueOf(R.string.settingUnit));
        this.settingName.add(Integer.valueOf(R.string.settingWeightTip));
        this.settingName.add(0);
        this.settingName.add(Integer.valueOf(R.string.settingFeedback));
        this.settingName.add(Integer.valueOf(R.string.settingAboutOkok));
        this.settingName.add(0);
        this.settingName.add(Integer.valueOf(R.string.settingClear));
        this.settingName.add(Integer.valueOf(R.string.settingGoogleFit));
        this.settingName.add(0);
        this.settingName.add(1);
        ArrayList arrayList2 = new ArrayList();
        this.settingDrawble = arrayList2;
        arrayList2.add(Integer.valueOf(R.mipmap.setting_device));
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_accout));
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_unit));
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_remind));
        this.settingDrawble.add(0);
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_feedback));
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_aboutokok));
        this.settingDrawble.add(0);
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_clear));
        this.settingDrawble.add(Integer.valueOf(R.mipmap.setting_google_fit));
        this.settingDrawble.add(0);
        this.settingDrawble.add(1);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        List<Integer> list = this.settingName;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        List<Integer> list = this.settingName;
        return list == null ? "" : list.get(i);
    }

    public int dp2px(float f) {
        return (int) ((f * this.mContext.getResources().getDisplayMetrics().density) + 0.5f);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        if (this.settingName.get(i).intValue() == 0) {
            View view2 = new View(this.mContext);
            view2.setLayoutParams(new AbsListView.LayoutParams(-1, 20));
            view2.setBackgroundColor(Color.rgb(240, 240, 245));
            return view2;
        } else if (this.settingName.get(i).intValue() == 1) {
            LinearLayout linearLayout = new LinearLayout(this.mContext);
            linearLayout.setLayoutParams(new AbsListView.LayoutParams(-1, -2));
            linearLayout.setPadding(dp2px(20.0f), dp2px(30.0f), dp2px(36.0f), dp2px(36.0f));
            linearLayout.setBackgroundColor(this.mContext.getResources().getColor(R.color.white));
            linearLayout.setGravity(17);
            CustomTextView customTextView = new CustomTextView(this.mContext);
            this.button = customTextView;
            customTextView.setLayoutParams(new AbsListView.LayoutParams(-1, -2));
            this.button.setBackgroundResource(R.drawable.red_corner_box);
            this.button.setPadding(0, dp2px(11.0f), 0, dp2px(11.0f));
            FontUtils.setTextTypeFace(this.mContext, this.button);
            this.button.setGravity(17);
            this.button.setText(R.string.loginOut);
            this.button.setTextColor(this.mContext.getResources().getColor(R.color.rd_close_bg));
            if (DataEngine.getInstance(this.mContext).isAccountLogined()) {
                linearLayout.setPadding(dp2px(65.0f), dp2px(30.0f), dp2px(65.0f), dp2px(36.0f));
                linearLayout.addView(this.button);
            }
            this.button.setOnClickListener(this.l);
            return linearLayout;
        } else {
            this.viewHolder = new ViewHolder();
            View inflate = this.mInflater.inflate(R.layout.item_setting, viewGroup, false);
            this.viewHolder.headImage = (ImageView) inflate.findViewById(R.id.item_setting_head_image);
            this.viewHolder.arrow = (ImageView) inflate.findViewById(R.id.item_setting_arrow);
            this.viewHolder.headName = (CustomTextView) inflate.findViewById(R.id.item_setting_head_name);
            this.viewHolder.value = (CustomTextView) inflate.findViewById(R.id.item_setting_value);
            this.viewHolder.wifi = (SwitchButton) inflate.findViewById(R.id.item_setting_wifi);
            this.viewHolder.headName.setTextColor(this.mContext.getResources().getColor(R.color.rd_close_bg));
            FontUtils.setTextTypeFace(this.mContext, this.viewHolder.headName);
            if (i == 7) {
                this.viewHolder.value.setVisibility(0);
                try {
                    this.viewHolder.value.setText(DataCleanManager.getTotalCacheSize(this.mContext));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            } else {
                this.viewHolder.value.setVisibility(4);
            }
            this.viewHolder.wifi.setVisibility(8);
            this.viewHolder.arrow.setVisibility(0);
            this.viewHolder.headImage.setImageResource(this.settingDrawble.get(i).intValue());
            this.viewHolder.headName.setText(this.settingName.get(i).intValue());
            return inflate;
        }
    }

    public void setOnChangedListener(OnChangedListener onChangedListener) {
        this.changedListener = onChangedListener;
    }

    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.l = onClickListener;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        View.OnClickListener onClickListener = this.l;
        if (onClickListener != null) {
            onClickListener.onClick(view);
        }
    }

    /* loaded from: classes.dex */
    private class ViewHolder {
        ImageView arrow;
        ImageView headImage;
        CustomTextView headName;
        CustomTextView value;
        SwitchButton wifi;

        private ViewHolder() {
        }
    }
}
