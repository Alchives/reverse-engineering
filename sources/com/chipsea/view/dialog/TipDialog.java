package com.chipsea.view.dialog;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class TipDialog extends BaseDialog implements View.OnClickListener {
    private CustomTextView cancel;
    private CustomTextView sure;
    private CustomTextView tip;

    public TipDialog(Context context, int i, int i2) {
        super(context);
        View inflate = LayoutInflater.from(context).inflate(R.layout.item_tip_view, (ViewGroup) null);
        this.dialog.addContentView(inflate, new LinearLayout.LayoutParams(i, i2));
        this.tip = (CustomTextView) inflate.findViewById(R.id.tip_text);
        this.sure = (CustomTextView) inflate.findViewById(R.id.tip_sure);
        CustomTextView customTextView = (CustomTextView) inflate.findViewById(R.id.tip_cancle);
        this.cancel = customTextView;
        customTextView.setOnClickListener(this);
        this.sure.setOnClickListener(this);
    }

    public void setLeftButtonText(int i) {
        CustomTextView customTextView = this.cancel;
        if (customTextView != null) {
            customTextView.setText(i);
        }
    }

    public void setRightButtonText(int i) {
        CustomTextView customTextView = this.sure;
        if (customTextView != null) {
            customTextView.setText(i);
        }
    }

    public Object getText() {
        CustomTextView customTextView = this.tip;
        if (customTextView != null) {
            return customTextView.getText();
        }
        return null;
    }

    public void setText(String str) {
        CustomTextView customTextView = this.tip;
        if (customTextView != null) {
            customTextView.setText(str);
        }
    }

    public void setText(int i) {
        CustomTextView customTextView = this.tip;
        if (customTextView != null) {
            customTextView.setText(i);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.sure && this.l != null) {
            this.l.onClick(this.sure);
        }
        dismiss();
    }
}
