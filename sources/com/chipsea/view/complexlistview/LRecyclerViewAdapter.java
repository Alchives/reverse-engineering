package com.chipsea.view.complexlistview;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public abstract class LRecyclerViewAdapter extends RecyclerView.Adapter<BaseHolder> {
    public static final int LOAD_MORE = 3357525;
    private int loadOverText;
    private LoadViewHolder mLoadViewHolder;
    private LRecyclerView recyclerView;

    protected abstract int getLItemCount();

    protected abstract int getLItemViewType(int i);

    protected abstract void onBindLViewHolder(BaseHolder baseHolder, int i);

    public abstract BaseHolder onCreateLViewHolder(ViewGroup viewGroup, int i);

    public void setLoadOverText(int i) {
        this.loadOverText = i;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public BaseHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        if (this.recyclerView == null && (viewGroup instanceof LRecyclerView)) {
            this.recyclerView = (LRecyclerView) viewGroup;
        }
        if (i != LOAD_MORE) {
            return onCreateLViewHolder(viewGroup, i);
        }
        LoadViewHolder loadViewHolder = new LoadViewHolder(R.layout.listview_footer, viewGroup, i);
        this.mLoadViewHolder = loadViewHolder;
        return loadViewHolder;
    }

    public void onBindViewHolder(BaseHolder baseHolder, int i) {
        if (baseHolder instanceof LoadViewHolder) {
            baseHolder.refreshData(1002, getItemCount() - 1);
        } else {
            onBindLViewHolder(baseHolder, i);
        }
    }

    public synchronized void setLoadState(int i) {
        LoadViewHolder loadViewHolder = this.mLoadViewHolder;
        if (loadViewHolder != null) {
            loadViewHolder.refreshData(Integer.valueOf(i), getItemCount() - 1);
        }
    }

    public void onViewAttachedToWindow(BaseHolder baseHolder) {
        Log.i("mengyuan", "onViewAttachedToWindow:" + baseHolder.getClass().toString());
    }

    public void onViewDetachedFromWindow(BaseHolder baseHolder) {
        Log.i("mengyuan", "onViewDetachedFromWindow:" + baseHolder.getClass().toString());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return getLItemCount() + 1;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (i == getItemCount() - 1) {
            return LOAD_MORE;
        }
        return getLItemViewType(i);
    }

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class LoadViewHolder extends BaseHolder<Integer> {
        TextView text = (TextView) this.itemView.findViewById(R.id.pull_to_refresh_loadmore_text);
        ProgressBar loadView = (ProgressBar) this.itemView.findViewById(R.id.pull_to_refresh_load_progress);

        public LoadViewHolder(int i, ViewGroup viewGroup, int i2) {
            super(i, viewGroup, i2);
            this.itemView.setOnClickListener(new View.OnClickListener(LRecyclerViewAdapter.this) { // from class: com.chipsea.view.complexlistview.LRecyclerViewAdapter.LoadViewHolder.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (LRecyclerViewAdapter.this.recyclerView != null) {
                        LRecyclerViewAdapter.this.recyclerView.loadMore();
                    }
                }
            });
        }

        public void refreshData(Integer num, int i) {
            int i2;
            super.refreshData((LoadViewHolder) num, i);
            this.itemView.setClickable(false);
            switch (num.intValue()) {
                case 1001:
                    this.loadView.setVisibility(0);
                    this.text.setVisibility(0);
                    this.text.setText(R.string.loadMore);
                    return;
                case 1002:
                case 1004:
                    this.loadView.setVisibility(4);
                    this.text.setVisibility(4);
                    return;
                case 1003:
                    this.loadView.setVisibility(8);
                    this.text.setVisibility(0);
                    TextView textView = this.text;
                    if (LRecyclerViewAdapter.this.loadOverText == 0) {
                        i2 = R.string.handlerRoleDataNomore;
                    } else {
                        i2 = LRecyclerViewAdapter.this.loadOverText;
                    }
                    textView.setText(i2);
                    return;
                default:
                    return;
            }
        }
    }
}
