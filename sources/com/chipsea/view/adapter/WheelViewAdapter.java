package com.chipsea.view.adapter;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import com.chipsea.code.util.ImageUtil;
import com.chipsea.view.text.CustomTextView;
import com.chipsea.view.wheel.TosGallery;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class WheelViewAdapter extends BaseAdapter {
    private Context context;
    private int gravity;
    private int mCenterColor;
    private int mHeight;
    private int mOthersColor;
    private int mCenterIndex = -1;
    private List<Integer> mHeightSelected = new ArrayList();

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public WheelViewAdapter(Context context, int i, int i2) {
        this.mHeight = 90;
        this.context = context;
        this.mHeight = ImageUtil.dip2px(context, 40.0f);
        while (i <= i2) {
            this.mHeightSelected.add(Integer.valueOf(i));
            i++;
        }
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.mHeightSelected.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.mHeightSelected.get(i);
    }

    public void setTextColor(int i, int i2, int i3) {
        this.mCenterIndex = i;
        this.mCenterColor = i2;
        this.mOthersColor = i3;
        notifyDataSetChanged();
    }

    public void setGravity(int i) {
        this.gravity = i;
    }

    public void setDateRanger(int i) {
        this.mHeightSelected = new ArrayList();
        for (int i2 = 1; i2 <= i; i2++) {
            this.mHeightSelected.add(Integer.valueOf(i2));
        }
        notifyDataSetChanged();
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        CustomTextView customTextView;
        if (view == null) {
            view = new CustomTextView(this.context);
            view.setLayoutParams(new TosGallery.LayoutParams(-1, this.mHeight));
            customTextView = (CustomTextView) view;
        } else {
            customTextView = null;
        }
        String sb = (this.mHeightSelected.get(i).intValue() < 10 ? new StringBuilder().append("0").append(this.mHeightSelected.get(i)) : new StringBuilder().append(this.mHeightSelected.get(i)).append("")).toString();
        if (customTextView == null) {
            customTextView = (CustomTextView) view;
        }
        customTextView.setTextSize(1, 21.0f);
        customTextView.setGravity(this.gravity);
        if (this.mCenterIndex == i) {
            customTextView.setTextColor(this.mCenterColor);
        } else {
            customTextView.setTextColor(this.mOthersColor);
        }
        customTextView.setText(sb);
        return view;
    }
}
