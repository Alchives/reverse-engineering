package com.chipsea.view.dialog;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.Window;
import android.view.WindowManager;
import com.chipsea.view.gif.GifImageView;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class LoadDialog extends Dialog {
    private Context context;
    private ViewHolder mViewHolder;

    public LoadDialog(Context context) {
        super(context);
        this.context = context;
    }

    protected LoadDialog(Context context, boolean z, DialogInterface.OnCancelListener onCancelListener) {
        super(context, z, onCancelListener);
        this.context = context;
    }

    public LoadDialog(Context context, int i) {
        super(context, i);
        this.context = context;
    }

    @Override // android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.item_issucess_dialog);
        setCanceledOnTouchOutside(false);
    }

    @Override // android.app.Dialog
    public void show() {
        super.show();
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        super.dismiss();
    }

    /* loaded from: classes.dex */
    class ViewHolder {
        GifImageView gifImageView;

        ViewHolder() {
        }
    }

    public static LoadDialog getShowDialog(Context context) {
        LoadDialog loadDialog = new LoadDialog(context, R.style.dialog_style);
        Window window = loadDialog.getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        window.setGravity(17);
        attributes.x = 0;
        attributes.y = 0;
        attributes.alpha = 1.0f;
        window.setAttributes(attributes);
        return loadDialog;
    }

    public static LoadDialog getShowDialog(Context context, int i, int i2) {
        LoadDialog loadDialog = new LoadDialog(context, R.style.dialog_style);
        Window window = loadDialog.getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        window.setGravity(17);
        attributes.x = i;
        attributes.y = i2;
        attributes.alpha = 1.0f;
        window.setAttributes(attributes);
        loadDialog.show();
        return loadDialog;
    }
}
