package com.chipsea.btcontrol.upscale.adapter;

import android.content.Context;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.LinearLayout;
import com.chipsea.code.business.ImageBusiness;
import com.chipsea.code.util.LogUtil;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.CircleImageView;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.util.List;

/* loaded from: classes.dex */
public class MatchMemberAdapter extends BaseAdapter {
    private static final String TAG = "MatchMemberAdapter";
    private boolean isAdd;
    private Context mContext;
    private List<RoleInfo> mRoleInfos;
    private int size;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public MatchMemberAdapter(Context context, List<RoleInfo> list, boolean z) {
        this.isAdd = z;
        this.mContext = context;
        this.mRoleInfos = list;
        getSize();
        if (z) {
            this.mRoleInfos.add(null);
        }
    }

    public void reset(List<RoleInfo> list) {
        this.mRoleInfos = list;
        if (this.isAdd) {
            list.add(null);
        }
        notifyDataSetChanged();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        List<RoleInfo> list = this.mRoleInfos;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    @Override // android.widget.Adapter
    public RoleInfo getItem(int i) {
        return this.mRoleInfos.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        LinearLayout linearLayout = new LinearLayout(this.mContext);
        linearLayout.setLayoutParams(new AbsListView.LayoutParams(-1, -1));
        linearLayout.setGravity(17);
        linearLayout.setOrientation(1);
        CustomTextView customTextView = new CustomTextView(this.mContext);
        customTextView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        customTextView.setSingleLine();
        customTextView.setEllipsize(TextUtils.TruncateAt.MIDDLE);
        customTextView.setTextColor(this.mContext.getResources().getColor(R.color.black));
        customTextView.setTextSize(28);
        customTextView.setTypeface(2);
        customTextView.setPadding(0, 16, 0, 0);
        customTextView.setGravity(17);
        CircleImageView circleImageView = new CircleImageView(this.mContext);
        int i2 = this.size;
        circleImageView.setLayoutParams(new LinearLayout.LayoutParams(i2, i2));
        if (!this.isAdd || i != this.mRoleInfos.size() - 1) {
            circleImageView.setBorderWidth(5);
            circleImageView.setBorderColor(this.mContext.getResources().getColor(R.color.borderColor));
            LogUtil.i(TAG, "++mRoleInfos.size()++" + this.mRoleInfos.size() + "++position+++" + i);
            if (this.mRoleInfos.size() > 0 && i >= 0 && i <= this.mRoleInfos.size() - 1 && this.mRoleInfos.get(i) != null) {
                customTextView.setText("" + this.mRoleInfos.get(i).getNickname());
            }
            circleImageView.setBackgroundResource(R.mipmap.default_head_image);
            ImageBusiness.setIcon(circleImageView, this.mRoleInfos.get(i).getIcon_image_path(), R.mipmap.default_head_image);
        } else {
            customTextView.setText(R.string.reportNewRole);
            circleImageView.setImageResource(R.mipmap.role_add);
        }
        linearLayout.addView(circleImageView);
        linearLayout.addView(customTextView);
        return linearLayout;
    }

    private int getSize() {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) this.mContext.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
        int i = (int) (((float) (displayMetrics.widthPixels / 3)) - (displayMetrics.density * 40.0f));
        this.size = i;
        return i;
    }
}
