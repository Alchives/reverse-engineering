package com.chipsea.btcontrol.newversion.view.activity;

import android.os.Bundle;
import androidx.fragment.app.FragmentTransaction;
import com.chipsea.btcontrol.fragment.DeviceFragment;
import com.chipsea.btcontrol.fragment.UnboundDeviceFragment;
import com.chipsea.btcontrol.upscale.base.SimpleActivity;
import com.chipsea.code.engine.DataEngine;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class SetingActivity extends SimpleActivity {
    private DataEngine mDataEngine;

    @Override // com.chipsea.btcontrol.upscale.base.SimpleActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_device_setting);
        initValue();
    }

    private void initValue() {
        this.mDataEngine = DataEngine.getInstance(this);
        FragmentTransaction beginTransaction = getSupportFragmentManager().beginTransaction();
        if (this.mDataEngine.isBluetoothBounded()) {
            beginTransaction.replace(R.id.device_fl, new DeviceFragment());
        } else {
            beginTransaction.replace(R.id.device_fl, new UnboundDeviceFragment());
        }
        beginTransaction.commit();
    }
}
