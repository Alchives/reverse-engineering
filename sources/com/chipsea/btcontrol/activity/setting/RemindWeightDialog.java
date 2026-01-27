package com.chipsea.btcontrol.activity.setting;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.TextView;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class RemindWeightDialog extends Activity implements View.OnClickListener {
    private ViewHolder mViewHolder;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.item_remind_weight_dialog);
        initViews();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.mViewHolder.ok) {
            Intent intent = new Intent();
            intent.setClassName("com.leaone.btcontrol.en", "com.chipsea.btcontrol.service.MusicService");
            stopService(intent);
            finish();
        }
    }

    private void initViews() {
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.ok = (TextView) findViewById(R.id.items_dialog_ok);
        this.mViewHolder.ok.setOnClickListener(this);
    }

    /* access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        TextView ok;

        ViewHolder() {
        }
    }
}
