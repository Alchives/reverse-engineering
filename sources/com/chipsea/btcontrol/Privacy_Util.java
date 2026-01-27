package com.chipsea.btcontrol;

import android.content.Context;
import android.text.SpannableStringBuilder;
import android.text.method.LinkMovementMethod;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import com.chipsea.code.util.LanguageUIUtil;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class Privacy_Util implements CompoundButton.OnCheckedChangeListener {
    private DilogClickListener dilogClickListener;

    public void init(Context context, TextView textView, CheckBox checkBox, DilogClickListener dilogClickListener) {
        this.dilogClickListener = dilogClickListener;
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(context.getString(R.string.register_privacy_protocol_txt));
        TextViewSpan1 textViewSpan1 = new TextViewSpan1(context);
        if (LanguageUIUtil.getInstance(context).isChinese()) {
            spannableStringBuilder.setSpan(textViewSpan1, 7, 16, 33);
        } else {
            spannableStringBuilder.setSpan(textViewSpan1, 29, 54, 33);
        }
        textView.setText(spannableStringBuilder);
        textView.setMovementMethod(LinkMovementMethod.getInstance());
        checkBox.setOnCheckedChangeListener(this);
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
        if (z) {
            DilogClickListener dilogClickListener = this.dilogClickListener;
            if (dilogClickListener != null) {
                dilogClickListener.sure();
                return;
            }
            return;
        }
        DilogClickListener dilogClickListener2 = this.dilogClickListener;
        if (dilogClickListener2 != null) {
            dilogClickListener2.canle();
        }
    }
}
