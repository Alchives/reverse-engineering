package com.chipsea.view.dialog;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.view_library.R;

/* loaded from: classes.dex */
public class TokenDialog extends BaseDialog implements View.OnClickListener {
    private CustomTextView sure;

    public TokenDialog(Context context, int i, int i2) {
        super(context);
        View inflate = LayoutInflater.from(context).inflate(R.layout.item_token_view, (ViewGroup) null);
        this.dialog.addContentView(inflate, new LinearLayout.LayoutParams(i, i2));
        CustomTextView customTextView = (CustomTextView) inflate.findViewById(R.id.tip_sure);
        this.sure = customTextView;
        customTextView.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.sure && this.l != null) {
            this.l.onClick(this.sure);
        }
        dismiss();
    }
}
