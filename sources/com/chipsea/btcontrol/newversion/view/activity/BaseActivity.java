package com.chipsea.btcontrol.newversion.view.activity;

import android.content.Intent;
import android.os.Bundle;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;

/* loaded from: classes.dex */
public abstract class BaseActivity extends AppCompatActivity {
    /* access modifiers changed from: protected */
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        hidTitle();
    }

    public void hidTitle() {
        supportRequestWindowFeature(1);
    }

    public void print(String str) {
        Toast.makeText(this, str, 0).show();
    }

    public void toActivty(Class cls) {
        startActivity(new Intent(this, cls));
    }

    public void atActivty(Class cls) {
        setResult(2, new Intent(this, cls));
        finish();
    }
}
