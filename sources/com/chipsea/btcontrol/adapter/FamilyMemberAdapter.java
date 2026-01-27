package com.chipsea.btcontrol.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import com.chipsea.code.business.ImageBusiness;
import com.chipsea.mode.RoleInfo;
import com.chipsea.view.CircleImageView;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class FamilyMemberAdapter extends BaseAdapter {
    private RoleInfo addRole;
    private int id;
    private boolean isDeleteable;
    private Context mContext;
    private int mHeight;
    private ArrayList<RoleInfo> mRoleInfos;
    private int mWidth;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public FamilyMemberAdapter(Context context, ArrayList<RoleInfo> arrayList, int i, int i2, int i3) {
        this.mContext = context;
        this.mRoleInfos = arrayList;
        this.mWidth = i;
        this.mHeight = i2;
        RoleInfo roleInfo = new RoleInfo();
        this.addRole = roleInfo;
        roleInfo.setNickname(context.getString(R.string.addNewRole));
        this.mRoleInfos.add(this.addRole);
        this.id = i3;
    }

    public void updata(ArrayList<RoleInfo> arrayList) {
        this.mRoleInfos = arrayList;
        arrayList.add(this.addRole);
        setDeleleable(false);
    }

    public boolean isDeleteable() {
        return this.isDeleteable;
    }

    public void setDeleleable(boolean z) {
        this.isDeleteable = z;
        notifyDataSetChanged();
    }

    @Override // android.widget.Adapter
    public int getCount() {
        ArrayList<RoleInfo> arrayList = this.mRoleInfos;
        if (arrayList == null) {
            return 0;
        }
        return arrayList.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        ArrayList<RoleInfo> arrayList = this.mRoleInfos;
        if (arrayList == null) {
            return null;
        }
        return arrayList.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View view2;
        ViewHolder viewHolder;
        if (view == null) {
            viewHolder = new ViewHolder();
            view2 = LayoutInflater.from(this.mContext).inflate(R.layout.item_family_member_view, (ViewGroup) null);
            view2.setLayoutParams(new AbsListView.LayoutParams(this.mWidth, this.mHeight));
            viewHolder.head = (CircleImageView) view2.findViewById(R.id.member_head_image);
            viewHolder.name = (CustomTextView) view2.findViewById(R.id.member_name);
            viewHolder.delete = (ImageView) view2.findViewById(R.id.member_delete);
            view2.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
            view2 = view;
        }
        viewHolder.name.setText(this.mRoleInfos.get(i).getNickname());
        if (i != this.mRoleInfos.size() - 1) {
            ImageBusiness.setIcon(viewHolder.head, this.mRoleInfos.get(i).getIcon_image_path(), R.mipmap.default_head_image);
            if (!this.isDeleteable) {
                viewHolder.delete.setVisibility(4);
            } else if (this.id == this.mRoleInfos.get(i).getId()) {
                viewHolder.delete.setVisibility(4);
            } else {
                viewHolder.delete.setVisibility(0);
            }
        } else {
            viewHolder.delete.setVisibility(4);
            viewHolder.head.setImageResource(R.mipmap.role_add);
        }
        return view2;
    }

    /* loaded from: classes.dex */
    private class ViewHolder {
        ImageView delete;
        CircleImageView head;
        CustomTextView name;

        private ViewHolder() {
        }
    }
}
