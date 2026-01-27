package com.chipsea.view.complexlistview;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* loaded from: classes.dex */
public class BaseHolder<T> extends RecyclerView.ViewHolder {
    public void refreshData(T t, int i) {
    }

    public BaseHolder(View view) {
        super(view);
    }

    /* JADX WARNING: Illegal instructions before constructor call */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public BaseHolder(int r2, android.view.ViewGroup r3, int r4) {
        /*
            r1 = this;
            android.content.Context r4 = r3.getContext()
            r3.getContext()
            java.lang.String r0 = "layout_inflater"
            java.lang.Object r4 = r4.getSystemService(r0)
            android.view.LayoutInflater r4 = (android.view.LayoutInflater) r4
            r0 = 0
            android.view.View r2 = r4.inflate(r2, r3, r0)
            r1.<init>(r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.chipsea.view.complexlistview.BaseHolder.<init>(int, android.view.ViewGroup, int):void");
    }
}
