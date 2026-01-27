package com.chipsea.btcontrol.adapter.holder;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class DynamicEmptyViewHolder extends RecyclerView.ViewHolder {
    public DynamicEmptyViewHolder(ViewGroup viewGroup) {
        this(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.item_dynamic_empty, viewGroup, false));
    }

    public DynamicEmptyViewHolder(View view) {
        super(view);
    }
}
