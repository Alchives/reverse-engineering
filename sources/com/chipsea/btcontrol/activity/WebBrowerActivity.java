package com.chipsea.btcontrol.activity;

import android.graphics.Bitmap;
import android.os.Bundle;
import android.view.View;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ImageView;
import com.bumptech.glide.load.Key;
import com.chipsea.code.util.LogUtil;
import com.chipsea.code.util.NetWorkUtil;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class WebBrowerActivity extends CommonActivity {
    private static final String APP_CACAHE_DIRNAME = "/webcache";
    private static final String TAG = "WebBrowerActivity";
    public static final String WEB_INTENT_FLAG = "webUrl";
    private ViewHolder mViewHolder;
    private String webUrl = "";

    /* access modifiers changed from: private */
    /* loaded from: classes.dex */
    public class ViewHolder {
        ImageView loadFailedView;
        WebView progressBar;
        WebView webView;

        private ViewHolder() {
        }
    }

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        String[] stringArrayExtra = getIntent().getStringArrayExtra(WEB_INTENT_FLAG);
        if (stringArrayExtra != null) {
            setContentSubView(R.layout.activity_web_brower, stringArrayExtra[1]);
            this.webUrl = stringArrayExtra[0];
            initView();
        }
    }

    private void initView() {
        ViewHolder viewHolder = new ViewHolder();
        this.mViewHolder = viewHolder;
        viewHolder.webView = (WebView) findViewById(R.id.webView);
        this.mViewHolder.progressBar = (WebView) findViewById(R.id.web_progressbar);
        this.mViewHolder.progressBar.setBackgroundColor(0);
        this.mViewHolder.progressBar.getBackground().setAlpha(0);
        this.mViewHolder.loadFailedView = (ImageView) findViewById(R.id.web_failed);
        this.mViewHolder.loadFailedView.setOnClickListener(this);
        initWebView();
        loadUrl(this.webUrl);
        this.mViewHolder.webView.setWebViewClient(new WebViewClient() { // from class: com.chipsea.btcontrol.activity.WebBrowerActivity.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView, String str) {
                webView.loadUrl(str);
                return super.shouldOverrideUrlLoading(webView, str);
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView, String str) {
                super.onPageFinished(webView, str);
                if (WebBrowerActivity.this.mViewHolder != null) {
                    WebBrowerActivity.this.mViewHolder.progressBar.setVisibility(8);
                }
            }

            @Override // android.webkit.WebViewClient
            public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
                super.onPageStarted(webView, str, bitmap);
                if (WebBrowerActivity.this.mViewHolder != null) {
                    WebBrowerActivity.this.setProgressBar();
                }
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView webView, int i, String str, String str2) {
                if (WebBrowerActivity.this.mViewHolder != null) {
                    WebBrowerActivity.this.mViewHolder.webView.setVisibility(8);
                    WebBrowerActivity.this.mViewHolder.progressBar.setVisibility(8);
                    WebBrowerActivity.this.mViewHolder.loadFailedView.setVisibility(0);
                    WebBrowerActivity.this.mViewHolder.loadFailedView.setImageResource(R.mipmap.web_refresh);
                }
            }
        });
    }

    protected void loadUrl(String str) {
        LogUtil.i(TAG, "URL: " + str);
        this.mViewHolder.webView.loadUrl(str);
    }

    /* access modifiers changed from: private */
    public void setProgressBar() {
        this.mViewHolder.progressBar.setVisibility(0);
        this.mViewHolder.progressBar.loadDataWithBaseURL(null, "<HTML><body style='background-color: transparent'><div style='background-color: transparent' align=center><IMG style='background-color: transparent' src='file:///android_asset/load.gif'/></div></body></html>", "text/html", Key.STRING_CHARSET_NAME, null);
        this.mViewHolder.webView.setVisibility(0);
        this.mViewHolder.loadFailedView.setVisibility(8);
    }

    /* access modifiers changed from: protected */
    @Override // com.chipsea.btcontrol.activity.CommonActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
    }

    private void initWebView() {
        this.mViewHolder.webView.getSettings().setJavaScriptEnabled(true);
        this.mViewHolder.webView.getSettings().setDefaultTextEncodingName("utf-8");
        if (!NetWorkUtil.isNetworkConnected(this)) {
            this.mViewHolder.webView.getSettings().setCacheMode(-1);
        }
        this.mViewHolder.webView.getSettings().setDomStorageEnabled(true);
        this.mViewHolder.webView.getSettings().setDatabaseEnabled(true);
        LogUtil.i(TAG, "cacheDirPath=" + (getFilesDir().getAbsolutePath() + APP_CACAHE_DIRNAME));
    }

    @Override // com.chipsea.btcontrol.activity.CommonActivity
    protected void onOtherClick(View view) {
        if (this.mViewHolder != null) {
            loadUrl(this.webUrl);
        }
    }
}
