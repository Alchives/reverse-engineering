package com.chipsea.btcontrol;

import android.content.Context;
import android.content.Intent;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.view.View;
import com.chipsea.btcontrol.activity.setting.LiencesActivity;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class TextViewSpan1 extends ClickableSpan {
    private Context context;

    public TextViewSpan1(Context context) {
        this.context = context;
    }

    @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
    public void updateDrawState(TextPaint textPaint) {
        textPaint.setColor(this.context.getResources().getColor(R.color.activityBackground));
        textPaint.setUnderlineText(true);
    }

    @Override // android.text.style.ClickableSpan
    public void onClick(View view) {
        this.context.startActivity(new Intent(this.context, LiencesActivity.class));
    }
}
