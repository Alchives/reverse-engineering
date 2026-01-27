package com.chipsea.btcontrol.newversion.view.fragment;

import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.bumptech.glide.load.Key;
import com.chipsea.btcontrol.newversion.utils.FontUtils;
import com.chipsea.code.util.LanguageUIUtil;
import com.chipsea.code.util.NetWorkUtil;
import com.chipsea.code.util.ScreenUtils;
import com.leaone.btcontrol.main.R;

/* loaded from: classes.dex */
public class NewSupportFragment extends Fragment implements View.OnClickListener {
    private String leaoneURL = "http://www.tookok.cn/qa/leaone/question.html";
    private ImageButton other;
    private TextView otherTv;
    private TextView title;
    private LinearLayout titleLl;
    private View view;
    private WebView webView;

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.view = layoutInflater.inflate(R.layout.new_fragment_support, viewGroup, false);
        initView();
        return this.view;
    }

    private void initView() {
        TextView textView = (TextView) this.view.findViewById(R.id.title_tv);
        this.title = textView;
        textView.setText(getString(R.string.rd_support_tv));
        this.other = (ImageButton) this.view.findViewById(R.id.other_ib);
        TextView textView2 = (TextView) this.view.findViewById(R.id.editer_tv);
        this.otherTv = textView2;
        textView2.setVisibility(8);
        this.other.setVisibility(0);
        this.other.setImageBitmap(BitmapFactory.decodeResource(getResources(), R.mipmap.reload));
        this.other.setOnClickListener(this);
        LinearLayout linearLayout = (LinearLayout) this.view.findViewById(R.id.title_ll);
        this.titleLl = linearLayout;
        linearLayout.setPadding(0, ScreenUtils.getStatusBarHeight(getActivity()), 0, 6);
        FontUtils.setNumTypeFace(getContext(), this.title);
        WebView webView = (WebView) this.view.findViewById(R.id.support_view);
        this.webView = webView;
        webView.getSettings().setJavaScriptEnabled(true);
        this.webView.getSettings().setLayoutAlgorithm(WebSettings.LayoutAlgorithm.SINGLE_COLUMN);
        this.webView.getSettings().setLoadWithOverviewMode(true);
        this.webView.getSettings().setUseWideViewPort(true);
        this.webView.getSettings().setBuiltInZoomControls(true);
        if (NetWorkUtil.getInstance(getContext()).isNetworkConnected()) {
            this.webView.getSettings().setCacheMode(-1);
        } else {
            this.webView.getSettings().setCacheMode(1);
        }
        if (LanguageUIUtil.getInstance(getActivity()).isJp()) {
            this.leaoneURL = "http://www.tookok.cn/qa/leaone/jp/question.html";
        } else if (LanguageUIUtil.getInstance(getActivity()).isRussia()) {
            this.leaoneURL = "http://www.tookok.cn/qa/leaone/ru/question.html";
        } else if (LanguageUIUtil.getInstance(getActivity()).isKo()) {
            this.leaoneURL = "http://www.tookok.cn/qa/leaone/ko/question.html";
        }
        this.webView.loadUrl(this.leaoneURL);
        this.webView.setWebViewClient(new WebViewClient() { // from class: com.chipsea.btcontrol.newversion.view.fragment.NewSupportFragment.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView2, String str) {
                webView2.loadUrl(str);
                return true;
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView webView2, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
                super.onReceivedError(webView2, webResourceRequest, webResourceError);
                webView2.loadData("<html><body></body></html>", "text/html", Key.STRING_CHARSET_NAME);
            }
        });
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view == this.other) {
            this.webView.reload();
        }
    }
}
