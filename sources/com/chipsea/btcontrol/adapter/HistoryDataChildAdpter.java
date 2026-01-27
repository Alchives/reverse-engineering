package com.chipsea.btcontrol.adapter;

import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.chipsea.btcontrol.adapter.holder.HistoryDataChildViewHolder;
import com.chipsea.btcontrol.helper.RoleDataItemParam;
import java.util.List;

/* loaded from: classes.dex */
public class HistoryDataChildAdpter extends RecyclerView.Adapter<HistoryDataChildViewHolder> {
    private static final int TYPE_DATA = 94631196;
    private List<RoleDataItemParam> itemParams;
    private int oneLineHeight;
    private int postion;

    public HistoryDataChildAdpter(List<RoleDataItemParam> list, int i, int i2) {
        this.itemParams = list;
        this.oneLineHeight = i;
        this.postion = i2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public HistoryDataChildViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (i == TYPE_DATA) {
            return new HistoryDataChildViewHolder(viewGroup, this.oneLineHeight, this.postion);
        }
        return null;
    }

    public void onBindViewHolder(HistoryDataChildViewHolder historyDataChildViewHolder, int i) {
        this.itemParams.get(i).setPosition(i);
        historyDataChildViewHolder.refreshData(this.itemParams.get(i), this.itemParams.size());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        List<RoleDataItemParam> list = this.itemParams;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        return TYPE_DATA;
    }
}
