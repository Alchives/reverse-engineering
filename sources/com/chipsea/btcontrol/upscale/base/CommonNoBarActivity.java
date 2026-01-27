package com.chipsea.btcontrol.upscale.base;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.chipsea.code.util.NetWorkUtil;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class CommonNoBarActivity extends SimpleActivity implements View.OnClickListener {
    LinearLayout baseLl;
    ImageView closeIcon;
    LinearLayout contentLayout;
    TextView handBto;
    RelativeLayout topRl;

    /* access modifiers changed from: protected */
    public void onHandClick(View view) {
    }

    /* access modifiers changed from: protected */
    public void onOtherClick(View view) {
    }

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.upscale.base.SimpleActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_common_no_bar);
        initView();
    }

    private void initView() {
        this.closeIcon = (ImageView) findViewById(R.id.closeIcon);
        this.handBto = (TextView) findViewById(R.id.handBto);
        this.contentLayout = (LinearLayout) findViewById(R.id.contentLayout);
        this.baseLl = (LinearLayout) findViewById(R.id.base_ll);
        this.topRl = (RelativeLayout) findViewById(R.id.top_ll);
        this.closeIcon.setOnClickListener(this);
        this.handBto.setOnClickListener(this);
    }

    protected void setCloseVisibity(int i) {
        this.closeIcon.setVisibility(i);
    }

    protected void setHandBtoVisibity(int i) {
        this.handBto.setVisibility(i);
    }

    protected void setHandBtoStr(String str) {
        this.handBto.setText(str);
    }

    protected void setHandBtoColor(int i) {
        this.handBto.setTextColor(getResources().getColor(i));
    }

    protected void setBaseLlBg(int i) {
        this.baseLl.setBackgroundColor(getResources().getColor(i));
    }

    protected void setTopRlBg(int i) {
        this.topRl.setBackgroundColor(i);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.closeIcon) {
            onFinish(view);
            return;
        }
        TextView textView = this.handBto;
        if (view == textView) {
            onHandClick(textView);
        } else {
            onOtherClick(view);
        }
    }

    protected void setContentSubView(int i) {
        this.contentLayout.addView(LayoutInflater.from(this).inflate(i, (ViewGroup) this.contentLayout, false));
    }

    public boolean judgeNetWork() {
        return NetWorkUtil.judgeNetWork(this);
    }
}
