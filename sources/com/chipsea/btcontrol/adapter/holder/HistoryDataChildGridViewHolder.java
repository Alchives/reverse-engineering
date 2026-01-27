package com.chipsea.btcontrol.adapter.holder;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.chipsea.btcontrol.adapter.HistoryDataChildAdpter;
import com.chipsea.btcontrol.helper.RoleDataItemParam;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.view.complexlistview.BaseHolder;
import com.leaone.btcontrol.main.R;
import java.util.List;

/* loaded from: classes.dex */
public class HistoryDataChildGridViewHolder extends BaseHolder<List<RoleDataItemParam>> {
    RecyclerView recyclerView;
    int screenWidth;

    public HistoryDataChildGridViewHolder(ViewGroup viewGroup) {
        this(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.item_history_data_child_grid, viewGroup, false));
    }

    public HistoryDataChildGridViewHolder(View view) {
        super(view);
        this.recyclerView = (RecyclerView) this.itemView.findViewById(R.id.item_history_data_child_list);
        this.screenWidth = ScreenUtils.getScreenWidth(this.itemView.getContext());
    }

    public void refreshData(List<RoleDataItemParam> list, int i) {
        super.refreshData((HistoryDataChildGridViewHolder) list, i);
        RecyclerView recyclerView = this.recyclerView;
        Context context = this.itemView.getContext();
        int i2 = 2;
        if (list.size() != 2) {
            i2 = 3;
        }
        recyclerView.setLayoutManager(new GridLayoutManager(context, i2));
        ViewGroup.LayoutParams layoutParams = this.recyclerView.getLayoutParams();
        int i3 = this.screenWidth / 3;
        layoutParams.height = (int) (((float) i3) * (list.size() % 3 == 0 ? ((float) (list.size() / 3)) + 0.05f : (float) ((list.size() / 3) + 1)));
        this.recyclerView.setLayoutParams(layoutParams);
        this.recyclerView.setAdapter(new HistoryDataChildAdpter(list, i3, i));
    }
}
