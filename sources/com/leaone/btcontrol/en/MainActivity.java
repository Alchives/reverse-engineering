package com.leaone.btcontrol.en;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import androidx.core.app.ActivityCompat;
import com.chipsea.btcontrol.AppEntry;
import com.chipsea.btcontrol.DilogClickListener;
import com.chipsea.btcontrol.PrivacyPermissionDilog;
import com.chipsea.code.util.PrefsUtil;

/* loaded from: classes.dex */
public class MainActivity extends Activity implements DilogClickListener {
    private static final int ACCESS_COARSE_LOCATION_REQUEST_CODE = 7;
    private Context _context;
    private PrivacyPermissionDilog privacyPermissionDilog;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this._context = this;
        if (!PrefsUtil.getInstance(this).getPrivacyAgreementStatus()) {
            if (this.privacyPermissionDilog == null) {
                this.privacyPermissionDilog = new PrivacyPermissionDilog(this._context, this);
            }
            this.privacyPermissionDilog.show();
            return;
        }
        initPermistion();
    }

    private void initPermistion() {
        if (Build.VERSION.SDK_INT < 23) {
            startApp();
        } else if (!PermissionUtils.hasSelfPermissions(this, PermissionUtils.getPermistion())) {
            ActivityCompat.requestPermissions(this, PermissionUtils.getPermistion(), 7);
        } else {
            startApp();
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 7) {
            if (PermissionUtils.verifyPermissions(iArr)) {
                startApp();
            } else {
                finish();
            }
        }
    }

    private void startApp() {
        AppEntry.welcome(this._context);
        finish();
    }

    @Override // com.chipsea.btcontrol.DilogClickListener
    public void canle() {
        finish();
    }

    @Override // com.chipsea.btcontrol.DilogClickListener
    public void sure() {
        PrefsUtil.getInstance(this._context).setPrivacyAgreementStatus(true);
        initPermistion();
    }
}
