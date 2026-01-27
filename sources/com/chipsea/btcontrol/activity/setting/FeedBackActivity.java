package com.chipsea.btcontrol.activity.setting;

import android.os.Bundle;
import android.view.View;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.btcontrol.helper.HttpsBusiness;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.listener.ApiImplListener;
import com.chipsea.view.edit.CustomEditText;
import com.chipsea.view.text.CustomTextView;
import com.leaone.btcontrol.main.R;
import java.lang.reflect.Type;

/* loaded from: classes.dex */
public class FeedBackActivity extends CommonActivity {
    private HttpsBusiness api;
    private ViewHolder mViewHolder;

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_feed_back, R.string.settingFeedback);
        initView();
    }

    private void initView() {
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.editText = (CustomEditText) findViewById(R.id.feed_back_content);
        this.mViewHolder.button = (CustomTextView) findViewById(R.id.feed_back_send);
        this.mViewHolder.button.setOnClickListener(this);
        this.api = new HttpsBusiness(this);
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        CustomTextView button;
        CustomEditText editText;

        ViewHolder() {
        }
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    public void onOtherClick(View view) {
        if (this.mViewHolder.editText.getText().toString().isEmpty()) {
            showToast(R.string.settingFeedBackTip);
            return;
        }
        this.api.feedback(DataEngine.getInstance(this).getAccount().getEmail(), this.mViewHolder.editText.getText().toString());
        this.api.setApiImplListener(new ApiImplListener() { // from class: com.chipsea.btcontrol.activity.setting.FeedBackActivity.1
            @Override // com.chipsea.code.listener.ApiImplListener
            public void onSuccess(Object obj, Type type) {
                FeedBackActivity.this.finish();
                FeedBackActivity.this.overridePendingTransition(R.anim.slide_left_in, R.anim.slide_right_out);
            }

            @Override // com.chipsea.code.listener.ApiImplListener
            public void onFailure(String str, int i) {
                FeedBackActivity.this.showToast(str);
            }
        });
    }
}
