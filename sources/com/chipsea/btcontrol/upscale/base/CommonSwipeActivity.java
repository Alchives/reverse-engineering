package com.chipsea.btcontrol.upscale.base;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.swiperefreshlayout.widget.SwipeRefreshLayout;
import com.chipsea.code.util.NetWorkUtil;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class CommonSwipeActivity extends SimpleActivity {
    LinearLayout contentLayout;
    SwipeRefreshLayout swipe;

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.upscale.base.SimpleActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_common_swipe);
        initView();
    }

    private void initView() {
        this.swipe = (SwipeRefreshLayout) findViewById(R.id.swipe);
        this.contentLayout = (LinearLayout) findViewById(R.id.contentLayout);
    }

    public void showSwipe() {
        this.swipe.setRefreshing(true);
    }

    public void dissmisSwipe() {
        this.swipe.setRefreshing(false);
        this.swipe.setEnabled(false);
    }

    protected void setContentSubView(int i) {
        this.contentLayout.addView(LayoutInflater.from(this).inflate(i, (ViewGroup) this.contentLayout, false));
    }

    public boolean judgeNetWork() {
        return NetWorkUtil.judgeNetWork(this);
    }
}
