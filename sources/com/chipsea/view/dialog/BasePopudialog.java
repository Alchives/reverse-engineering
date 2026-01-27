package com.chipsea.view.dialog;

import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.widget.PopupWindow;
import com.chipsea.code.listener.OnChangedListener;

/* loaded from: classes.dex */
public class BasePopudialog extends PopupWindow {
    protected View.OnClickListener l;
    protected Context mContext;
    protected OnChangedListener onChangedListener;

    public BasePopudialog(Context context) {
        this.mContext = context;
        setBackgroundDrawable(new ColorDrawable(2113929216));
        setInputMethodMode(1);
        setSoftInputMode(16);
        setOutsideTouchable(true);
        setFocusable(true);
    }

    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.l = onClickListener;
    }

    public void seOnChangedListener(OnChangedListener onChangedListener) {
        this.onChangedListener = onChangedListener;
    }
}
