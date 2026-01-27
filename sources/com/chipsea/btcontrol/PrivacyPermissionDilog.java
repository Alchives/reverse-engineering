package com.chipsea.btcontrol;

import android.app.Dialog;
import android.content.Context;
import android.text.SpannableStringBuilder;
import android.text.method.LinkMovementMethod;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.chipsea.code.util.LanguageUIUtil;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class PrivacyPermissionDilog extends Dialog implements View.OnClickListener {
    private TextView agreeTv;
    private Context context;
    private DilogClickListener dilogClickListener;
    private TextView disAgreeTv;
    private TextView yisiUserTv;

    public PrivacyPermissionDilog(Context context, DilogClickListener dilogClickListener) {
        super(context, R.style.mydialog);
        this.context = context;
        this.dilogClickListener = dilogClickListener;
        View inflate = LayoutInflater.from(getContext()).inflate(R.layout.privacy_permission_dilog, (ViewGroup) null);
        initView(inflate);
        setCancelable(false);
        setContentView(inflate);
    }

    private void initView(View view) {
        this.yisiUserTv = (TextView) view.findViewById(R.id.connect_tv);
        this.agreeTv = (TextView) view.findViewById(R.id.agree_tv);
        this.disAgreeTv = (TextView) view.findViewById(R.id.dis_agree_tv);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(view.getContext().getString(R.string.dilog_privacy_protocol_txt1));
        TextViewSpan1 textViewSpan1 = new TextViewSpan1(this.context);
        if (LanguageUIUtil.getInstance(this.context).isChinese()) {
            spannableStringBuilder.setSpan(textViewSpan1, 37, 44, 33);
        } else {
            spannableStringBuilder.setSpan(textViewSpan1, 63, 80, 33);
        }
        this.yisiUserTv.setText(spannableStringBuilder);
        this.yisiUserTv.setMovementMethod(LinkMovementMethod.getInstance());
        this.agreeTv.setOnClickListener(this);
        this.disAgreeTv.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.agreeTv) {
            DilogClickListener dilogClickListener = this.dilogClickListener;
            if (dilogClickListener != null) {
                dilogClickListener.sure();
            }
        } else {
            DilogClickListener dilogClickListener2 = this.dilogClickListener;
            if (dilogClickListener2 != null) {
                dilogClickListener2.canle();
            }
        }
        dismiss();
    }
}
