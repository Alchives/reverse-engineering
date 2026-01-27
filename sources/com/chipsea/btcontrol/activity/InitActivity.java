package com.chipsea.btcontrol.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.os.Bundle;
import android.os.Handler;
import android.view.KeyEvent;
import android.widget.ImageView;
import com.chipsea.btcontrol.activity.account.LogonActivity;
import com.chipsea.btcontrol.newversion.utils.Account;
import com.chipsea.btcontrol.newversion.view.activity.NewMainActivity;
import com.chipsea.code.business.ImageBusiness;
import com.chipsea.code.business.ScaleParser;
import com.chipsea.code.business.SyncBusiness;
import com.chipsea.code.engine.DataEngine;
import com.chipsea.code.util.CacheUtil;
import com.chipsea.code.util.FileUtil;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.NetWorkUtil;
import com.chipsea.code.util.PrefsUtil;
import com.chipsea.code.util.ScreenUtils;
import com.chipsea.mode.json.JsonProductInfo;
import com.leaone.btcontrol.main.R;
import java.util.Map;

/* loaded from: classes.dex */
public class InitActivity extends Activity {
    private static final String TAG = "InitActivity";
    private static final int TIME_OUT = 2000;
    private ImageView boot;
    private boolean isKeyBack;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_init);
        this.boot = (ImageView) findViewById(R.id.boot_img);
        initBoot();
        if (DataEngine.getInstance(this).isAccountLogined() && Account.getInstance(this).isCurrentAccountDataLoaded()) {
            SyncBusiness.getInstance(this).syncRoleData();
        }
    }

    public void initBoot() {
        if (!FileUtil.isFileExist(FileUtil.CHIPSEA_ROOT_DIR)) {
            LogUtil.i(TAG, "目录不存在,准备创建...");
            FileUtil.createSDDir(FileUtil.CHIPSEA_ROOT_DIR);
        }
    }

    private void setBootImage() {
        Bitmap bitmap;
        String str;
        JsonProductInfo jsonProductInfo;
        if (DataEngine.getInstance(this).isBluetoothBounded()) {
            Map<String, JsonProductInfo> productMap = PrefsUtil.getInstance(this).getProductMap();
            if (productMap == null || (jsonProductInfo = productMap.get(ScaleParser.getInstance((Context) this).getScale().getProduct_id() + "")) == null) {
                str = "";
            } else {
                str = "cbootimg-" + jsonProductInfo.getCompany_id() + "/" + ScreenUtils.getScreenMode(this);
            }
            if (NetWorkUtil.isNetworkConnected(this)) {
                new ImageBusiness(this).getImage(str);
            }
            CacheUtil instance = CacheUtil.getInstance(this);
            bitmap = instance.getBitmapFromMemCache(str.replace("/", ""));
            if (bitmap == null) {
                bitmap = instance.getImageFromFile(str.replace("/", ""));
            }
        } else {
            bitmap = null;
        }
        if (bitmap != null) {
            this.boot.setImageBitmap(bitmap);
            new Handler().postDelayed(new Runnable() { // from class: com.chipsea.btcontrol.activity.InitActivity.1
                @Override // java.lang.Runnable
                public void run() {
                    if (!InitActivity.this.isKeyBack) {
                        InitActivity.this.toActivity(true);
                    }
                }
            }, 2000);
            return;
        }
        toActivity(false);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 4) {
            return super.onKeyDown(i, keyEvent);
        }
        this.isKeyBack = true;
        System.exit(0);
        return true;
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        init();
    }

    /* access modifiers changed from: private */
    public void toActivity(boolean z) {
        DataEngine instance = DataEngine.getInstance(this);
        Intent intent = new Intent();
        if (!instance.isAccountLogined()) {
            intent.setClass(this, LogonActivity.class);
        } else if (instance.hasMainRole()) {
            intent.setClass(this, NewMainActivity.class);
        } else {
            intent.setClass(this, LogonActivity.class);
        }
        startActivity(intent);
        finish();
        if (z) {
            overridePendingTransition(R.anim.slide_right_in, R.anim.slide_left_out);
        }
    }

    private void init() {
        setBootImage();
    }
}
