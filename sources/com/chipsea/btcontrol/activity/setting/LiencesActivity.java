package com.chipsea.btcontrol.activity.setting;

import android.os.Bundle;
import android.webkit.WebView;
import com.chipsea.btcontrol.activity.CommonActivity;
import com.chipsea.code.util.LanguageUIUtil;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class LiencesActivity extends CommonActivity {
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentSubView(R.layout.activity_lience, R.string.settinglicenseAndSecarit);
        WebView webView = (WebView) findViewById(R.id.license);
        webView.getSettings().setJavaScriptEnabled(true);
        webView.loadUrl(LanguageUIUtil.getInstance(this).getHtml());
    }
}
