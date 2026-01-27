package com.chipsea.btcontrol.newversion.view.widget;

import android.app.Dialog;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class NoWindowsDilog extends Dialog {
    public TextView connect;
    public TextView tipTv;

    public NoWindowsDilog(Context context) {
        super(context, R.style.mydialog);
        View inflate = LayoutInflater.from(getContext()).inflate(R.layout.dilog_no_window, (ViewGroup) null);
        initView(inflate);
        setContentView(inflate);
    }

    private void initView(View view) {
        this.tipTv = (TextView) view.findViewById(R.id.tip_tv);
        this.connect = (TextView) view.findViewById(R.id.connect_tv);
    }
}
