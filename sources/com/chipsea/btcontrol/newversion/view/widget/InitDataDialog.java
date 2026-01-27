package com.chipsea.btcontrol.newversion.view.widget;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.drawable.ColorDrawable;
import android.view.WindowManager;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class InitDataDialog extends Dialog {
    private Activity mActivity;
    private TextView mPercentText = (TextView) findViewById(R.id.percent);
    private ProgressBar mProgressBar = (ProgressBar) findViewById(R.id.progressBar1);

    public InitDataDialog(Activity activity) {
        super(activity);
        this.mActivity = activity;
        requestWindowFeature(1);
        getWindow().setContentView(R.layout.dialog_init_data);
        WindowManager.LayoutParams attributes = getWindow().getAttributes();
        attributes.width = -1;
        attributes.height = -2;
        attributes.gravity = 48;
        getWindow().setAttributes(attributes);
        getWindow().setBackgroundDrawable(new ColorDrawable(0));
        setCanceledOnTouchOutside(false);
        setCancelable(false);
    }

    public void setPercent(int i) {
        this.mPercentText.setText(i + "%");
        this.mProgressBar.setProgress(i);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        Activity activity = this.mActivity;
        if (activity != null && !activity.isFinishing()) {
            super.dismiss();
            this.mActivity = null;
        }
    }
}
