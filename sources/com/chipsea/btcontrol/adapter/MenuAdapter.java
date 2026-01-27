package com.chipsea.btcontrol.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class MenuAdapter extends BaseAdapter {
    private LayoutInflater mInflater;
    private List<Integer> menuDrawble;
    private List<Integer> menuName;

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return (long) i;
    }

    public MenuAdapter(Context context) {
        this.mInflater = LayoutInflater.from(context);
        initList();
    }

    private void initList() {
        ArrayList arrayList = new ArrayList();
        this.menuName = arrayList;
        arrayList.add(Integer.valueOf(R.string.menuWeightDynamic));
        this.menuName.add(Integer.valueOf(R.string.menuFamily));
        this.menuName.add(Integer.valueOf(R.string.settingDevice));
        this.menuName.add(Integer.valueOf(R.string.menuSetting));
        ArrayList arrayList2 = new ArrayList();
        this.menuDrawble = arrayList2;
        arrayList2.add(Integer.valueOf(R.mipmap.menu_trend));
        this.menuDrawble.add(Integer.valueOf(R.mipmap.menu_family));
        this.menuDrawble.add(Integer.valueOf(R.mipmap.menu_dym));
        this.menuDrawble.add(Integer.valueOf(R.mipmap.menu_setting));
    }

    @Override // android.widget.Adapter
    public int getCount() {
        List<Integer> list = this.menuName;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        List<Integer> list = this.menuName;
        return list == null ? "" : list.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        View view2;
        ViewHolder viewHolder;
        if (view == null) {
            viewHolder = new ViewHolder();
            view2 = this.mInflater.inflate(R.layout.item_menu, viewGroup, false);
            viewHolder.headImage = (ImageView) view2.findViewById(R.id.menu_head_image);
            viewHolder.headName = (CustomTextView) view2.findViewById(R.id.menu_head_name);
            viewHolder.statePoint = (ImageView) view2.findViewById(R.id.menu_server_flag);
            view2.setTag(viewHolder);
        } else {
            viewHolder = (ViewHolder) view.getTag();
            view2 = view;
        }
        viewHolder.headImage.setImageResource(this.menuDrawble.get(i).intValue());
        viewHolder.headName.setText(this.menuName.get(i).intValue());
        return view2;
    }

    /* loaded from: classes.dex */
    private class ViewHolder {
        ImageView headImage;
        CustomTextView headName;
        ImageView statePoint;

        private ViewHolder() {
        }
    }
}
