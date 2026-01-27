package com.chipsea.view.dialog;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class BaseDialog {
    protected Context context;
    protected Dialog dialog;
    protected View.OnClickListener l;

    public BaseDialog(Context context) {
        this.context = context;
        this.dialog = new Dialog(context, R.style.dialog_style);
    }

    public void addView(View view) {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) this.context.getSystemService("window")).getDefaultDisplay().getMetrics(displayMetrics);
        this.dialog.addContentView(view, new LinearLayout.LayoutParams((int) (((float) displayMetrics.widthPixels) * 0.9f), -2));
    }

    public boolean isShowing() {
        return this.dialog.isShowing();
    }

    public void showDialog() {
        if (this.dialog != null) {
            Context context = this.context;
            if (!(context instanceof Activity) || !((Activity) context).isFinishing()) {
                this.dialog.show();
            }
        }
    }

    public void dismiss() {
        Dialog dialog = this.dialog;
        if (dialog != null) {
            dialog.dismiss();
        }
    }

    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.l = onClickListener;
    }
}
